// Pure prediction logic (no Flutter, easy to unit test).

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
  }) : starts = ([...starts.map(dateOnly)]..sort());

  final List<DateTime> starts; // sorted, actual period start dates
  final int cycleLength; // user's default
  final int periodLength;
  final bool estimatesEnabled;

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
    final all = _allStarts();
    for (var i = 0; i < all.length; i++) {
      final off = diffDays(day, all[i]);
      if (off >= 0 && off < periodLength) {
        return i < starts.length ? DayType.period : DayType.predictedPeriod;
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
