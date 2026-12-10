// Pure prediction logic (no Flutter, easy to unit test).

import 'dart:math' as math;

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

/// Whole days between a and b (a - b), DST safe.
int diffDays(DateTime a, DateTime b) => DateTime.utc(
  a.year,
  a.month,
  a.day,
).difference(DateTime.utc(b.year, b.month, b.day)).inDays;

String dateKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

enum DayType { period, predictedPeriod, ovulation, fertile, none }

enum Phase { menstruation, follicular, fertile, ovulation, luteal }

class CycleEngine {
  CycleEngine({
    required List<DateTime> starts,
    required this.cycleLength,
    required this.periodLength,
    this.estimatesEnabled = true,
    List<DateTime>? periodDays,
  }) : starts = ([...starts.map(dateOnly)]..sort()),
       periodDays = periodDays?.map(dateKey).toSet();

  final List<DateTime> starts; // sorted, actual period start dates
  final int cycleLength; // user's default
  final int periodLength;
  final bool estimatesEnabled;
  final Set<String>? periodDays;

  static const lutealLength = 14;

  /// Cycle lengths computed from consecutive logged starts (plausible only).
  List<int> get cycleLengths {
    final out = <int>[];
    for (var i = 1; i < starts.length; i++) {
      final d = diffDays(starts[i], starts[i - 1]);
      if (d >= 15 && d <= 60) out.add(d);
    }
    return out;
  }

  /// Average of the last 6 real cycles, otherwise the user's setting.
  int get avgCycle {
    final l = cycleLengths;
    if (l.isEmpty) return cycleLength;
    final recent = l.length > 6 ? l.sublist(l.length - 6) : l;
    return (recent.reduce((a, b) => a + b) / recent.length).round();
  }

  DateTime? get lastStart => starts.isEmpty ? null : starts.last;

  DateTime? get nextPeriod => !estimatesEnabled || lastStart == null
      ? null
      : addDays(lastStart!, avgCycle);

  DateTime? get nextOvulation =>
      nextPeriod == null ? null : addDays(nextPeriod!, -lutealLength);

  /// All starts: real ones followed by predicted ones.
  List<DateTime> _allStarts() {
    if (starts.isEmpty) return const [];
    if (!estimatesEnabled) return starts;
    final out = [...starts];
    for (var k = 1; k <= 12; k++) {
      out.add(addDays(starts.last, avgCycle * k));
    }
    return out;
  }

  DayType typeOf(DateTime day) {
    day = dateOnly(day);
    if (periodDays?.contains(dateKey(day)) == true) return DayType.period;
    final all = _allStarts();
    for (var i = 0; i < all.length; i++) {
      final off = diffDays(day, all[i]);
      if (off >= 0 && off < periodLength) {
        if (i >= starts.length) return DayType.predictedPeriod;
        if (periodDays == null) return DayType.period;
        // The latest period is probably still going after its last logged
        // day: show the rest of it as expected, not as "no period".
        if (i == starts.length - 1 && day.isAfter(_lastLoggedOfLatestRun)) {
          return DayType.predictedPeriod;
        }
      }
      if (estimatesEnabled && i > 0) {
        final ov = addDays(all[i], -lutealLength);
        final o = diffDays(day, ov);
        if (o == 0) return DayType.ovulation;
        if (o >= -5 && o <= 1) return DayType.fertile;
      }
    }
    return DayType.none;
  }

  /// Last logged day of the run that starts at the latest start.
  DateTime get _lastLoggedOfLatestRun {
    var d = starts.last;
    while (periodDays!.contains(dateKey(addDays(d, 1)))) {
      d = addDays(d, 1);
    }
    return d;
  }

  /// 1-based day of the current cycle, or null if no data / before first start.
  int? cycleDay(DateTime today) {
    if (lastStart == null) return null;
    final d = diffDays(dateOnly(today), lastStart!);
    return d < 0 ? null : d + 1;
  }

  /// Days until next period (negative = late).
  int? daysUntilNext(DateTime today) =>
      nextPeriod == null ? null : diffDays(nextPeriod!, dateOnly(today));

  Phase? phase(DateTime today) {
    if (!estimatesEnabled) return null;
    final cd = cycleDay(today);
    if (cd == null) return null;
    final t = typeOf(today);
    if (t == DayType.period) return Phase.menstruation;
    // Expected rest of the current period (see typeOf).
    if (t == DayType.predictedPeriod && cd <= periodLength) {
      return Phase.menstruation;
    }
    if (t == DayType.ovulation) return Phase.ovulation;
    if (t == DayType.fertile) return Phase.fertile;
    final ovDay = avgCycle - lutealLength + 1;
    return cd < ovDay ? Phase.follicular : Phase.luteal;
  }

  /// 0 = very regular .. larger = less regular. null if < 3 cycles.
  double? get variability {
    final l = cycleLengths;
    if (l.length < 3) return null;
    final mean = l.reduce((a, b) => a + b) / l.length;
    final v =
        l.map((x) => (x - mean) * (x - mean)).reduce((a, b) => a + b) /
        l.length;
    return v == 0 ? 0 : _sqrt(v);
  }

  static double _sqrt(double x) {
    var g = x / 2;
    for (var i = 0; i < 20; i++) {
      g = (g + x / g) / 2;
    }
    return g;
  }
}

/// How sure the next-period estimate is.
enum Confidence {
  /// No full cycle logged yet: based on the cycle length setting.
  learning,

  /// 1–2 cycles logged, or cycles that vary a lot.
  low,

  /// 3+ cycles that vary by up to about 4 days.
  medium,

  /// 3+ cycles that vary by up to about 2 days.
  high,
}

/// The next period as a window instead of one day (common pain point: wrong
/// single dates for irregular cycles, design/FLO_PAIN_POINTS.md #6).
class PeriodWindow {
  const PeriodWindow({
    required this.likely,
    required this.earliest,
    required this.latest,
    required this.confidence,
    required this.cycles,
    this.shortest,
    this.longest,
  });

  final DateTime likely;
  final DateTime earliest;
  final DateTime latest;
  final Confidence confidence;

  /// Logged cycles the estimate uses (the last 6 at most).
  final int cycles;
  final int? shortest;
  final int? longest;

  /// Cycles differ by more than 9 days.
  bool get varies =>
      shortest != null && longest != null && longest! - shortest! > 9;

  bool contains(DateTime day) =>
      !dateOnly(day).isBefore(earliest) && !dateOnly(day).isAfter(latest);
}

extension PeriodWindowEstimate on CycleEngine {
  /// The window for the next period, from the last logged start. Works
  /// whether or not single-date estimates are on (energy mode shows it too).
  PeriodWindow? get nextWindow {
    final last = lastStart;
    if (last == null) return null;
    final all = cycleLengths;
    final recent = all.length > 6 ? all.sublist(all.length - 6) : all;
    final n = recent.length;
    final likely = addDays(last, avgCycle);
    double sd = 0;
    if (n > 1) {
      final mean = recent.reduce((a, b) => a + b) / n;
      var v = 0.0;
      for (final x in recent) {
        v += (x - mean) * (x - mean);
      }
      sd = math.sqrt(v / n);
    }
    final Confidence confidence;
    int spread;
    if (n == 0) {
      confidence = Confidence.learning;
      spread = 3;
    } else if (n < 3) {
      confidence = Confidence.low;
      spread = sd.ceil() < 3 ? 3 : sd.ceil();
    } else if (sd <= 2) {
      confidence = Confidence.high;
      spread = sd.ceil() < 1 ? 1 : sd.ceil();
    } else if (sd <= 4) {
      confidence = Confidence.medium;
      spread = sd.ceil();
    } else {
      confidence = Confidence.low;
      spread = sd.ceil();
    }
    spread = spread.clamp(1, 7);
    return PeriodWindow(
      likely: likely,
      earliest: addDays(likely, -spread),
      latest: addDays(likely, spread),
      confidence: confidence,
      cycles: n,
      shortest: n == 0 ? null : recent.reduce((a, b) => a < b ? a : b),
      longest: n == 0 ? null : recent.reduce((a, b) => a > b ? a : b),
    );
  }
}
