import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/domain/services/ttc.dart';

/// Conversations Petaly starts by itself in Messages (the common assistant chats),
/// built locally from the user's data: no AI call, works offline.
enum ThreadKind { phase, symptom, pregnancyWeek, ttcTest }

class LumaThread {
  const LumaThread({
    required this.id,
    required this.kind,
    required this.date,
    this.phase,
    this.symptom,
    this.week,
  });

  /// Stable id (read state is kept per id).
  final String id;
  final ThreadKind kind;
  final DateTime date;
  final Phase? phase;
  final String? symptom;
  final int? week;
}

/// Symptoms with a scripted check-in.
const checkInSymptoms = [
  'Cramps',
  'Headache',
  'Bloating',
  'Fatigue',
  'Acne',
  'Back pain',
  'Nausea',
  'Cravings',
];

/// The threads for [today], newest first.
List<LumaThread> lumaThreads({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required String goal,
  required bool energyMode,
  required DateTime today,
  DateTime? dueDate,
}) {
  today = dateOnly(today);
  final out = <LumaThread>[];

  if (goal == 'Follow my pregnancy') {
    if (dueDate != null) {
      final p = PregnancyProgress.fromDue(dueDate, today);
      if (p.week >= 4 && p.week <= 42) {
        out.add(
          LumaThread(
            id: 'preg-week-${p.week}',
            kind: ThreadKind.pregnancyWeek,
            date: addDays(today, -p.dayOfWeek),
            week: p.week,
          ),
        );
      }
    }
  } else if (!energyMode) {
    final phase = engine.phase(today);
    final start = engine.lastStart;
    if (phase != null && start != null) {
      // The day this phase began in the current cycle.
      var from = today;
      while (from.isAfter(start) && engine.phase(addDays(from, -1)) == phase) {
        from = addDays(from, -1);
      }
      out.add(
        LumaThread(
          id: 'phase-${phase.name}-${dateKey(start)}',
          kind: ThreadKind.phase,
          date: from,
          phase: phase,
        ),
      );
    }
    if (goal == 'Trying to conceive' && start != null) {
      final s = ttcStatus(engine: engine, logs: logs, today: today);
      if (s.moment == TtcMoment.testNow) {
        out.add(
          LumaThread(
            id: 'ttc-test-${dateKey(start)}',
            kind: ThreadKind.ttcTest,
            date: today,
          ),
        );
      }
    }
  }

  // Check-ins for symptoms logged today or yesterday (one per symptom).
  final seen = <String>{};
  for (final d in [today, addDays(today, -1)]) {
    for (final s in logs[dateKey(d)]?.symptoms ?? const <String>{}) {
      if (!checkInSymptoms.contains(s) || !seen.add(s)) continue;
      out.add(
        LumaThread(
          id: 'sym-$s-${dateKey(d)}',
          kind: ThreadKind.symptom,
          date: d,
          symptom: s,
        ),
      );
    }
  }

  out.sort((a, b) => b.date.compareTo(a.date));
  return out;
}
