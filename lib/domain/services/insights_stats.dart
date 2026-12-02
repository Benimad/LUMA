import 'dart:math' as math;

import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Usual adult ranges (ACOG): cycle 21–35 days, period 2–7 days, and a
/// cycle is "regular" when recent lengths differ by 7 days or less.
const usualCycle = (min: 21, max: 35);
const usualPeriod = (min: 2, max: 7);
const regularVariation = 7;

bool inUsualCycle(int days) => days >= usualCycle.min && days <= usualCycle.max;

/// One cycle of the history: day types from its start, newest first.
class CycleSpan {
  const CycleSpan({
    required this.start,
    required this.length,
    required this.current,
    required this.types,
  });

  final DateTime start;

  /// Days so far for the current cycle.
  final int length;
  final bool current;
  final List<DayType> types;

  int get periodDays => types.takeWhile((t) => t == DayType.period).length;
}

/// Every cycle (newest first). Gaps the engine ignores (< 15 or > 60
/// days) are left out the same way.
List<CycleSpan> cycleHistory(CycleEngine e, DateTime today) {
  today = dateOnly(today);
  final s = e.starts;
  final out = <CycleSpan>[];
  for (var i = 0; i < s.length; i++) {
    final current = i == s.length - 1;
    final length = current
        ? diffDays(today, s[i]) + 1
        : diffDays(s[i + 1], s[i]);
    if (length < 1 || (!current && (length < 15 || length > 60))) continue;
    out.add(
      CycleSpan(
        start: s[i],
        length: length,
        current: current,
        types: [for (var o = 0; o < length; o++) e.typeOf(addDays(s[i], o))],
      ),
    );
  }
  return out.reversed.toList();
}

/// Longest minus shortest of the last 6 complete cycles; null below 3.
int? cycleVariation(CycleEngine e) {
  final l = e.cycleLengths;
  if (l.length < 3) return null;
  final recent = l.sublist(math.max(0, l.length - 6));
  return recent.reduce(math.max) - recent.reduce(math.min);
}

/// Complete cycles for the trend chart, oldest first (at most [max]).
List<({DateTime start, int days})> completedCycles(
  CycleEngine e, {
  int max = 8,
}) {
  final s = e.starts;
  final out = <({DateTime start, int days})>[];
  for (var i = 0; i + 1 < s.length; i++) {
    final d = diffDays(s[i + 1], s[i]);
    if (d >= 15 && d <= 60) out.add((start: s[i], days: d));
  }
  return out.length > max ? out.sublist(out.length - max) : out;
}

/// 1-based cycle day of [day] in the cycle that contains it.
int? cycleDayOf(List<DateTime> starts, DateTime day) {
  for (var i = starts.length - 1; i >= 0; i--) {
    if (!day.isBefore(starts[i])) return diffDays(day, starts[i]) + 1;
  }
  return null;
}

/// How often a symptom or mood was logged, and on which cycle days
/// (10th–90th percentile, so one odd day doesn't stretch the range).
typedef LoggedStat = ({String value, int count, int fromDay, int toDay});

List<LoggedStat> loggedStats(
  List<DateTime> starts,
  Map<String, DayLog> logs,
  Iterable<String> Function(DayLog) pick, {
  int max = 5,
}) {
  final days = <String, List<int>>{};
  for (final MapEntry(key: k, value: log) in logs.entries) {
    final cd = cycleDayOf(starts, DateTime.parse(k));
    for (final v in pick(log)) {
      (days[v] ??= []).add(cd ?? 0);
    }
  }
  final out = <LoggedStat>[];
  for (final MapEntry(key: v, value: list) in days.entries) {
    final known = list.where((d) => d > 0).toList()..sort();
    int at(double q) => known[((known.length - 1) * q).round()];
    out.add((
      value: v,
      count: list.length,
      fromDay: known.isEmpty ? 0 : at(0.1),
      toDay: known.isEmpty ? 0 : at(0.9),
    ));
  }
  out.sort((a, b) => b.count.compareTo(a.count));
  return out.take(max).toList();
}
