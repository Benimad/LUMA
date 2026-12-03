import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';

/// Free questions per day without Premium (Premium has no daily limit).
const freeAsksPerDay = 3;

/// The anonymous summary sent with a question to the "ask" Edge Function:
/// cycle day, estimated phase and next period, and the symptoms and moods
/// logged in the last 7 days. Never the name or notes.
Map<String, Object> buildAskContext({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required String goal,
  required bool energyMode,
  required DateTime today,
  DateTime? dueDate,
}) {
  final day = dateOnly(today);
  final pregnant = goal == 'Follow my pregnancy';
  final out = <String, Object>{};
  if (goal.isNotEmpty) out['goal'] = goal;
  if (pregnant && dueDate != null) {
    out['pregnancyWeek'] = PregnancyProgress.fromDue(dueDate, day).week;
  }
  if (!pregnant) {
    final cd = engine.cycleDay(day);
    if (cd != null) out['cycleDay'] = cd;
    final phase = energyMode ? null : engine.phase(day);
    if (phase != null) out['phase'] = phase.name;
    final w = engine.nextWindow;
    if (w != null && !energyMode) {
      out['nextPeriodInDays'] = diffDays(w.likely, day);
      out['confidence'] = w.confidence.name;
    }
    if (engine.typeOf(day) == DayType.period) out['onPeriod'] = true;
  }
  final symptoms = <String>{};
  final moodsSeen = <String>{};
  for (var i = 0; i < 7; i++) {
    final log = logs[dateKey(addDays(day, -i))];
    if (log == null) continue;
    symptoms.addAll(log.symptoms.where((s) => s != noSymptoms));
    moodsSeen.addAll(log.moods.map(moodLabel));
  }
  if (symptoms.isNotEmpty) out['symptoms'] = symptoms.toList();
  if (moodsSeen.isNotEmpty) out['moods'] = moodsSeen.toList();
  return out;
}
