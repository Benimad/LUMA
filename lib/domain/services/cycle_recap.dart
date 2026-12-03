import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// The review of the cycle that just ended (DESIGN.md 35), shown for the
/// first days of the new one.
class CycleRecap {
  const CycleRecap({
    required this.start,
    required this.length,
    required this.average,
    required this.loggedDays,
    this.periodDays,
    this.topSymptom,
    this.topSymptomCount = 0,
    this.topMood,
  });

  /// First day of the finished cycle (also the recap's id).
  final DateTime start;
  final int length;
  final int average;

  /// Days with flow logged from its first day, when known.
  final int? periodDays;
  final int loggedDays;
  final String? topSymptom;
  final int topSymptomCount;
  final String? topMood;
}

/// The recap while the new cycle is at most [showFor] days old.
CycleRecap? cycleRecap({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required DateTime today,
  int showFor = 10,
}) {
  today = dateOnly(today);
  final s = engine.starts;
  if (s.length < 2) return null;
  final start = s[s.length - 2];
  final end = s.last; // the new cycle's first day
  final sinceNew = diffDays(today, end);
  if (sinceNew < 0 || sinceNew >= showFor) return null;
  final length = diffDays(end, start);
  if (length < 15 || length > 60) return null;

  var logged = 0;
  var period = 0;
  var stillPeriod = true;
  final symptoms = <String, int>{};
  final moods = <String, int>{};
  for (var i = 0; i < length; i++) {
    final log = logs[dateKey(addDays(start, i))];
    if (stillPeriod && (log?.flow ?? 0) > 0) {
      period++;
    } else {
      stillPeriod = false;
    }
    if (log == null || log.isEmpty) continue;
    logged++;
    for (final x in log.symptoms) {
      if (x != noSymptoms) symptoms[x] = (symptoms[x] ?? 0) + 1;
    }
    for (final m in log.moods) {
      moods[m] = (moods[m] ?? 0) + 1;
    }
  }
  MapEntry<String, int>? top(Map<String, int> m) =>
      m.isEmpty ? null : m.entries.reduce((a, b) => b.value > a.value ? b : a);
  final ts = top(symptoms);
  return CycleRecap(
    start: start,
    length: length,
    average: engine.avgCycle,
    periodDays: period == 0 ? null : period,
    loggedDays: logged,
    topSymptom: ts?.key,
    topSymptomCount: ts?.value ?? 0,
    topMood: top(moods)?.key,
  );
}
