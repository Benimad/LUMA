import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/chart_data.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/insights_stats.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 9);
  final s1 = DateTime(2026, 10, 14);
  final s2 = DateTime(2026, 11, 11); // 28 days
  final s3 = DateTime(2026, 12, 4); // 23 days, current
  final starts = [s1, s2, s3];
  final logs = {
    dateKey(s1): DayLog(flow: 3, symptoms: {'Cramps'}, moods: {'sad'}),
    dateKey(addDays(s1, 1)): DayLog(symptoms: {'Cramps', noSymptoms}),
    dateKey(s2): DayLog(symptoms: {'Cramps'}, moods: {'sad', 'calm'}),
    dateKey(addDays(s2, 20)): DayLog(symptoms: {'Headache'}),
    dateKey(today): DayLog(moods: {'happy'}),
  };

  test('mood series: one value per day, averaged, null when none', () {
    final m = moodSeries(logs, today, days: 30);
    expect(m.length, 30);
    expect(m.last, 5);
    expect(m[29 - diffDays(today, s2)], 2.5); // sad 1 + calm 4
    expect(m.where((v) => v != null).length, 2);
  });

  test('feeling strips count each cycle day, most logged first', () {
    final f = feelingStrips(logs, starts, length: 28);
    expect(f.first.value, 'Cramps');
    expect(f.first.counts[0], 2); // day 1 of two cycles
    expect(f.first.counts[1], 1);
    expect(f.first.total, 3);
    expect(f.map((s) => s.value), containsAll(['sad', 'Headache']));
    expect(f.firstWhere((s) => s.value == 'sad').mood, isTrue);
    expect(f.any((s) => s.value == noSymptoms), isFalse);
  });

  test('symptom timeline joins the last cycles, oldest first', () {
    final e = CycleEngine(starts: starts, cycleLength: 28, periodLength: 5);
    final t = symptomTimeline(logs, cycleHistory(e, today));
    expect(t.cycles.map((c) => c.start), [s1, s2, s3]);
    expect(t.length, 28 + 23 + 6);
    expect(t.rows.first.value, 'Cramps');
    expect(t.rows.first.days, [0, 1, 28]);
    expect(t.rows[1].days, [48]);
  });
}
