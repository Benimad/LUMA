import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// "Export my data": everything Petaly stores about the user, in open formats
/// (a common pain point: export there goes through support chat).

/// One row per logged day (and per period start), oldest first.
String buildLogsCsv(AppState s) {
  final days = <String>{
    ...s.logs.keys,
    ...s.periodStarts.map(dateKey),
    ...s.periodDays.map(dateKey),
  }.toList()..sort();
  String cell(Object? v) {
    final text = switch (v) {
      null => '',
      Iterable<Object?> list => list.join('; '),
      _ => '$v',
    };
    final needsQuotes = text.contains(RegExp(r'[",\n;]'));
    return needsQuotes ? '"${text.replaceAll('"', '""')}"' : text;
  }

  const header = [
    'date',
    'period_start',
    'flow',
    'moods',
    'symptoms',
    'discharge',
    'sex',
    'activity',
    'other',
    'birth_control_pill',
    'other_pills',
    'ovulation_test',
    'pregnancy_test',
    'water_glasses',
    'weight_kg',
    'temperature_c',
    'note',
    'period_day',
  ];
  final starts = s.periodStarts.map(dateKey).toSet();
  final rows = [
    header.join(','),
    for (final d in days)
      () {
        final l = s.logs[d];
        return [
          d,
          starts.contains(d) ? 'yes' : '',
          l == null ? '' : const ['', 'light', 'medium', 'heavy'][l.flow],
          l?.moods,
          l?.symptoms,
          l?.discharge,
          l?.sex,
          l?.activity,
          l?.other,
          l?.pill,
          l?.pills,
          l?.ovulationTest,
          l?.pregnancyTest,
          (l?.water ?? 0) == 0 ? null : l!.water,
          l?.weightKg,
          l?.temperatureC,
          l?.note.trim().isEmpty ?? true ? null : l!.note,
          s.isPeriodDay(DateTime.parse(d)) ? 'yes' : '',
        ].map(cell).join(',');
      }(),
  ];
  return '${rows.join('\n')}\n';
}

/// The full backup: settings, period starts and every log.
String buildFullJson(AppState s, {DateTime? now}) {
  final data = {
    'app': 'Petaly',
    'format': 2,
    'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
    'profile': {
      'displayName': s.displayName,
      'goal': s.goal,
      'healthGoals': s.healthGoals,
      'cycleLength': s.cycleLength,
      'periodLength': s.periodLength,
      'dueDate': s.dueDate == null ? null : dateKey(s.dueDate!),
      'remindersOptIn': s.remindersOptIn,
      'imperialUnits': s.imperialUnits,
      'customPills': s.customPills,
    },
    'periodStarts': s.periodStarts.map(dateKey).toList(),
    'periodDays': (s.periodDays.toList()..sort()).map(dateKey).toList(),
    'logs': {
      for (final e
          in (s.logs.entries.toList()..sort((a, b) => a.key.compareTo(b.key))))
        e.key: e.value.toJson(),
    },
  };
  return const JsonEncoder.withIndent('  ').convert(data);
}
