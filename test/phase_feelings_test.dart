import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/phase_feelings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final s1 = DateTime(2026, 9, 1);
  final s2 = DateTime(2026, 9, 29); // 28-day cycle
  final starts = [s1, s2];

  PhaseGroup? on(int offset, {bool flow = false}) => phaseGroupOn(
    addDays(s1, offset),
    starts,
    avgCycle: 28,
    periodLength: 5,
    flow: flow,
  );

  test('phase groups follow the real cycle', () {
    expect(on(-1), isNull);
    expect(on(0), PhaseGroup.period);
    expect(on(4), PhaseGroup.period);
    expect(on(5), PhaseGroup.follicular);
    expect(on(8), PhaseGroup.follicular); // ovulation 14, window 9..15
    expect(on(9), PhaseGroup.ovulation);
    expect(on(15), PhaseGroup.ovulation);
    expect(on(16), PhaseGroup.luteal);
    expect(on(27), PhaseGroup.luteal);
    expect(on(28), PhaseGroup.period); // next start
    expect(on(6, flow: true), PhaseGroup.period); // a longer period
    expect(on(28 + 28), isNull); // past the expected cycle
  });

  test('top mood and symptom per phase, ties stable', () {
    final e = CycleEngine(starts: starts, cycleLength: 28, periodLength: 5);
    final logs = {
      dateKey(s1): DayLog(flow: 3, symptoms: {'Cramps'}, moods: {'sad'}),
      dateKey(addDays(s1, 1)): DayLog(flow: 2, symptoms: {'Cramps'}),
      dateKey(addDays(s1, 12)): DayLog(moods: {'energetic'}),
      dateKey(addDays(s1, 24)): DayLog(
        symptoms: {'Bloating', 'Fatigue'},
        moods: {'irritable'},
      ),
      dateKey(addDays(s1, 25)): DayLog(symptoms: {noSymptoms}),
    };
    final f = {for (final p in phaseFeelings(logs, e)) p.group: p};
    expect(f[PhaseGroup.period]!.days, 2);
    expect(f[PhaseGroup.period]!.mood, 'sad');
    expect(f[PhaseGroup.period]!.symptom, 'Cramps');
    expect(f[PhaseGroup.follicular]!.days, 0);
    expect(f[PhaseGroup.ovulation]!.mood, 'energetic');
    expect(f[PhaseGroup.ovulation]!.symptom, isNull);
    expect(f[PhaseGroup.luteal]!.symptom, 'Bloating');
    expect(f[PhaseGroup.luteal]!.days, 1); // "fine" day not counted
  });
}
