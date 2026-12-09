import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/phase_feelings.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';

/// Free questions per day without Premium (Premium has no daily limit).
const freeAsksPerDay = 3;

/// The anonymous summary sent with a question to the "ask" Edge Function:
/// cycle day, estimated phase and next period, her cycle history (lengths),
/// each of the last 7 days (flow, symptoms, moods, lifestyle, activity,
/// water, discharge, tests, pill), what she usually logs in each phase and
/// her most frequent symptoms of the last 90 days. Only stored option names
/// and numbers: never the name, notes, sex, weight or custom pill names.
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

  if (!pregnant && !energyMode) {
    final lengths = engine.cycleLengths;
    out['cycles'] = <String, Object>{
      'avgLength': engine.avgCycle,
      'periodLength': engine.periodLength,
      'logged': lengths.length,
      if (lengths.isNotEmpty)
        'recentLengths': lengths.length > 6
            ? lengths.sublist(lengths.length - 6)
            : lengths,
      if (engine.lastStart != null)
        'lastStartDaysAgo': diffDays(day, engine.lastStart!),
    };
    final patterns = [
      for (final f in phaseFeelings(logs, engine))
        if (f.days >= 2 && (f.mood != null || f.symptom != null))
          <String, Object>{
            'phase': f.group.name,
            'days': f.days,
            if (f.mood != null) 'mood': moodLabel(f.mood!),
            if (f.symptom != null) 'symptom': f.symptom!,
          },
    ];
    if (patterns.isNotEmpty) out['phasePatterns'] = patterns;
  }

  final days = <Map<String, Object>>[];
  for (var i = 0; i < 7; i++) {
    final d = addDays(day, -i);
    final log = logs[dateKey(d)];
    if (log == null || log.isEmpty) continue;
    final cd = pregnant ? null : engine.cycleDay(d);
    final entry = <String, Object>{
      'daysAgo': i,
      'cycleDay': ?cd,
      if (log.flow > 0) 'flow': flowLabels[log.flow.clamp(0, 3)],
      if (log.symptoms.isNotEmpty) 'symptoms': log.symptoms.toList(),
      if (log.moods.isNotEmpty) 'moods': log.moods.map(moodLabel).toList(),
      if (log.other.isNotEmpty) 'lifestyle': log.other.toList(),
      if (log.activity.isNotEmpty) 'activity': log.activity.toList(),
      if (log.water > 0) 'water': log.water,
      'discharge': ?log.discharge,
      'ovulationTest': ?log.ovulationTest,
      'pregnancyTest': ?log.pregnancyTest,
      'pill': ?log.pill,
      if (log.temperatureC != null)
        'temperatureC': (log.temperatureC! * 10).round() / 10,
    };
    if (entry.length > 1) days.add(entry);
  }
  if (days.isNotEmpty) out['days'] = days;

  final often = <String, int>{};
  for (var i = 0; i < 90; i++) {
    final log = logs[dateKey(addDays(day, -i))];
    if (log == null) continue;
    for (final s in log.symptoms) {
      if (s != noSymptoms) often[s] = (often[s] ?? 0) + 1;
    }
  }
  final top = often.entries.where((e) => e.value >= 2).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  if (top.isNotEmpty) {
    out['oftenLogged'] = [for (final e in top.take(6)) '${e.key} x${e.value}'];
  }
  return out;
}
