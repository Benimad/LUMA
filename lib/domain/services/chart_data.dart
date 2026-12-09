// Data for the Insights charts (DESIGN.md 46). Pure Dart, no Flutter.

import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';

/// 1 (low) .. 5 (bright) for each stored mood value.
const moodScore = <String, int>{
  'happy': 5,
  'energetic': 5,
  'calm': 4,
  'sensitive': 3,
  'swings': 2,
  'anxious': 2,
  'irritable': 2,
  'sad': 1,
};

/// Average mood score for each of the last [days] days (oldest first,
/// ending [today]); null on days without a mood.
List<double?> moodSeries(
  Map<String, DayLog> logs,
  DateTime today, {
  int days = 30,
}) {
  today = dateOnly(today);
  return [
    for (var i = days - 1; i >= 0; i--)
      () {
        final scores = [
          for (final m in logs[dateKey(addDays(today, -i))]?.moods ?? const {})
            ?moodScore[m],
        ];
        if (scores.isEmpty) return null;
        return scores.reduce((a, b) => a + b) / scores.length;
      }(),
  ];
}

/// How often one mood or symptom was logged on each cycle day.
class FeelingStrip {
  const FeelingStrip({
    required this.value,
    required this.mood,
    required this.counts,
  });

  /// Stored value ('calm', 'Cramps').
  final String value;
  final bool mood;

  /// Index 0 = cycle day 1.
  final List<int> counts;

  int get total => counts.fold(0, (a, b) => a + b);
}

/// The [max] most logged moods and symptoms, each spread over cycle days
/// 1..[length]. Days past [length] (a long cycle) are left out.
List<FeelingStrip> feelingStrips(
  Map<String, DayLog> logs,
  List<DateTime> starts, {
  required int length,
  int max = 4,
}) {
  final counts = <(String, bool), List<int>>{};
  for (final MapEntry(key: k, value: log) in logs.entries) {
    final day = DateTime.tryParse(k);
    if (day == null) continue;
    final cd = cycleDayOf(starts, day);
    if (cd == null || cd > length) continue;
    void add(String v, bool mood) =>
        (counts[(v, mood)] ??= List.filled(length, 0))[cd - 1]++;
    for (final m in log.moods) {
      add(m, true);
    }
    for (final s in log.symptoms) {
      if (s != noSymptoms) add(s, false);
    }
  }
  final out =
      [
        for (final MapEntry(key: (v, mood), value: c) in counts.entries)
          FeelingStrip(value: v, mood: mood, counts: c),
      ]..sort((a, b) {
        final c = b.total.compareTo(a.total);
        return c != 0 ? c : a.value.compareTo(b.value);
      });
  return out.take(max).toList();
}

/// The last cycles side by side and, for the most logged symptoms, the
/// days they were logged (indexes into the joined cycles).
class SymptomTimeline {
  const SymptomTimeline({required this.cycles, required this.rows});

  /// Oldest first; the last one is the current cycle (days so far).
  final List<CycleSpan> cycles;
  final List<({String value, List<int> days})> rows;

  int get length => cycles.fold(0, (a, c) => a + c.length);
}

SymptomTimeline symptomTimeline(
  Map<String, DayLog> logs,
  List<CycleSpan> history, {
  int cycles = 3,
  int max = 4,
}) {
  final shown = history.take(cycles).toList().reversed.toList();
  final days = <String, List<int>>{};
  var offset = 0;
  for (final c in shown) {
    for (var o = 0; o < c.length; o++) {
      final log = logs[dateKey(addDays(c.start, o))];
      for (final s in log?.symptoms ?? const <String>{}) {
        if (s != noSymptoms) (days[s] ??= []).add(offset + o);
      }
    }
    offset += c.length;
  }
  final rows =
      [
        for (final MapEntry(key: v, value: d) in days.entries)
          (value: v, days: d),
      ]..sort((a, b) {
        final c = b.days.length.compareTo(a.days.length);
        return c != 0 ? c : a.value.compareTo(b.value);
      });
  return SymptomTimeline(cycles: shown, rows: rows.take(max).toList());
}
