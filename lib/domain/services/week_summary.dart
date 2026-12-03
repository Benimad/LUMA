import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Monday of [day]'s week: the weekly report's id.
DateTime weekStart(DateTime day) {
  day = dateOnly(day);
  return addDays(day, -(day.weekday - 1));
}

/// Counts from the last 7 days for the weekly report (DESIGN.md 37):
/// numbers and stored names only, never notes.
Map<String, Object> buildWeekSummary(Map<String, DayLog> logs, DateTime today) {
  today = dateOnly(today);
  var logged = 0;
  var period = 0;
  var water = 0;
  var waterDays = 0;
  final symptoms = <String, int>{};
  final moods = <String, int>{};
  for (var i = 0; i < 7; i++) {
    final log = logs[dateKey(addDays(today, -i))];
    if (log == null || log.isEmpty) continue;
    logged++;
    if (log.flow > 0) period++;
    if (log.water > 0) {
      water += log.water;
      waterDays++;
    }
    for (final s in log.symptoms) {
      if (s != noSymptoms) symptoms[s] = (symptoms[s] ?? 0) + 1;
    }
    for (final m in log.moods) {
      final name = moodLabel(m);
      moods[name] = (moods[name] ?? 0) + 1;
    }
  }
  List<String> counted(Map<String, int> m) {
    final e = m.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return [for (final x in e) '${x.key} x${x.value}'];
  }

  return {
    'loggedDays': logged,
    'periodDays': period,
    'symptoms': counted(symptoms),
    'moods': counted(moods),
    if (waterDays > 0) 'waterAvg': (water / waterDays).round(),
  };
}
