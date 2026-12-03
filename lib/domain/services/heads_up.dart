import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/symptom_patterns.dart';

/// A symptom that came back at the same moment in at least 2 cycles, and
/// the next day that moment starts (DESIGN.md 34).
typedef HeadsUp = ({String symptom, DateTime date});

/// Heads-ups from today on, earliest first (one per day).
List<HeadsUp> headsUps({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required DateTime today,
}) {
  today = dateOnly(today);
  final next = engine.nextWindow?.likely;
  final last = engine.lastStart;
  if (next == null || last == null) return const [];
  final ovulation = addDays(next, -CycleEngine.lutealLength);
  DateTime? startOf(CycleMoment m) => switch (m) {
    CycleMoment.period => next,
    // The last days before the period (late luteal phase).
    CycleMoment.beforePeriod => addDays(next, -4),
    CycleMoment.fertile => addDays(ovulation, -5),
    CycleMoment.afterPeriod => () {
      final thisCycle = addDays(last, engine.periodLength);
      return thisCycle.isBefore(today)
          ? addDays(next, engine.periodLength)
          : thisCycle;
    }(),
  };
  final byDay = <String, HeadsUp>{};
  for (final p in symptomPatterns(engine: engine, logs: logs, today: today)) {
    final m = p.moment;
    if (m == null) continue;
    final date = startOf(m);
    if (date == null || date.isBefore(today)) continue;
    byDay.putIfAbsent(dateKey(date), () => (symptom: p.symptom, date: date));
  }
  return byDay.values.toList()..sort((a, b) => a.date.compareTo(b.date));
}
