// How you feel in each phase, counted from your own logs (Insights v3,
// DESIGN.md 45). Pure Dart, no Flutter.

import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Phase groups shown on Insights: period, follicular, the fertile window
/// with ovulation, luteal.
enum PhaseGroup { period, follicular, ovulation, luteal }

/// The phase group of a past [day], from the real period [starts].
///
/// A cycle runs from one start to the next (the last one uses [avgCycle]).
/// Days with flow logged count as period. Returns null before the first
/// start or past the end of the expected cycle.
PhaseGroup? phaseGroupOn(
  DateTime day,
  List<DateTime> starts, {
  required int avgCycle,
  required int periodLength,
  bool flow = false,
}) {
  day = dateOnly(day);
  final i = starts.lastIndexWhere((s) => !s.isAfter(day));
  if (i < 0) return null;
  final s = starts[i];
  final length = i + 1 < starts.length ? diffDays(starts[i + 1], s) : avgCycle;
  final off = diffDays(day, s);
  if (off >= length) return null;
  if (flow || off < periodLength) return PhaseGroup.period;
  final ov = length - CycleEngine.lutealLength;
  if (off < ov - 5) return PhaseGroup.follicular;
  if (off <= ov + 1) return PhaseGroup.ovulation;
  return PhaseGroup.luteal;
}

/// Most logged mood and symptom in one phase group.
class PhaseFeeling {
  const PhaseFeeling({
    required this.group,
    required this.days,
    this.mood,
    this.symptom,
  });

  final PhaseGroup group;

  /// Logged days in this group with a mood or a symptom.
  final int days;

  /// Stored values ('calm', 'Cramps'); null when none was logged.
  final String? mood;
  final String? symptom;
}

/// One entry per phase group, in cycle order.
List<PhaseFeeling> phaseFeelings(Map<String, DayLog> logs, CycleEngine e) {
  final moods = {for (final g in PhaseGroup.values) g: <String, int>{}};
  final symptoms = {for (final g in PhaseGroup.values) g: <String, int>{}};
  final days = {for (final g in PhaseGroup.values) g: 0};
  for (final entry in logs.entries) {
    final log = entry.value;
    final sym = log.symptoms.where((s) => s != noSymptoms);
    if (log.moods.isEmpty && sym.isEmpty) continue;
    final day = DateTime.tryParse(entry.key);
    if (day == null) continue;
    final g = phaseGroupOn(
      day,
      e.starts,
      avgCycle: e.avgCycle,
      periodLength: e.periodLength,
      flow: log.flow > 0,
    );
    if (g == null) continue;
    days[g] = days[g]! + 1;
    for (final m in log.moods) {
      moods[g]![m] = (moods[g]![m] ?? 0) + 1;
    }
    for (final s in sym) {
      symptoms[g]![s] = (symptoms[g]![s] ?? 0) + 1;
    }
  }
  String? top(Map<String, int> m) {
    if (m.isEmpty) return null;
    final list = m.entries.toList()
      ..sort((a, b) {
        final c = b.value.compareTo(a.value);
        return c != 0 ? c : a.key.compareTo(b.key); // stable on ties
      });
    return list.first.key;
  }

  return [
    for (final g in PhaseGroup.values)
      PhaseFeeling(
        group: g,
        days: days[g]!,
        mood: top(moods[g]!),
        symptom: top(symptoms[g]!),
      ),
  ];
}
