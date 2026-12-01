import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:flutter_test/flutter_test.dart';

CycleEngine engine(
  List<DateTime> starts, {
  int cycleLength = 28,
  int periodLength = 5,
}) => CycleEngine(
  starts: starts,
  cycleLength: cycleLength,
  periodLength: periodLength,
);

void main() {
  group('diffDays', () {
    test('counts whole calendar days', () {
      expect(diffDays(DateTime(2026, 1, 31), DateTime(2026, 1, 1)), 30);
      expect(diffDays(DateTime(2026, 1, 1), DateTime(2026, 1, 31)), -30);
      expect(diffDays(DateTime(2026, 3, 1), DateTime(2026, 2, 28)), 1);
    });

    test('ignores the time of day', () {
      expect(
        diffDays(DateTime(2026, 3, 29, 0, 30), DateTime(2026, 3, 28, 23, 0)),
        1,
      );
      expect(
        diffDays(DateTime(2026, 3, 28, 23, 59), DateTime(2026, 3, 28, 0, 1)),
        0,
      );
    });

    test('is DST safe (US and EU, spring and autumn)', () {
      // US spring forward: 2026-03-08. EU spring forward: 2026-03-29.
      // EU fall back: 2026-10-25. US fall back: 2026-11-01.
      expect(diffDays(DateTime(2026, 3, 9), DateTime(2026, 3, 7)), 2);
      expect(diffDays(DateTime(2026, 3, 30), DateTime(2026, 3, 28)), 2);
      expect(diffDays(DateTime(2026, 10, 26), DateTime(2026, 10, 24)), 2);
      expect(diffDays(DateTime(2026, 11, 2), DateTime(2026, 10, 31)), 2);
      expect(diffDays(DateTime(2026, 12, 31), DateTime(2026, 1, 1)), 364);
    });

    test('addDays keeps midnight across DST', () {
      final d = addDays(DateTime(2026, 3, 28), 2);
      expect(d, DateTime(2026, 3, 30));
      expect(d.hour, 0);
    });
  });

  group('avgCycle and cycleLengths', () {
    test('falls back to the user setting with fewer than 2 starts', () {
      expect(engine([]).avgCycle, 28);
      expect(engine([DateTime(2026, 1, 1)], cycleLength: 32).avgCycle, 32);
    });

    test('averages logged starts (input order does not matter)', () {
      final e = engine([
        DateTime(2026, 3, 3), // +31
        DateTime(2026, 1, 1),
        DateTime(2026, 1, 31), // +30
      ]);
      expect(e.cycleLengths, [30, 31]);
      expect(e.avgCycle, 31); // 30.5 rounds up
    });

    test('uses only the last 6 cycles', () {
      final starts = [DateTime(2025, 1, 1)];
      // 3 cycles of 40 days, then 6 of 28 days.
      for (final len in [40, 40, 40, 28, 28, 28, 28, 28, 28]) {
        starts.add(addDays(starts.last, len));
      }
      final e = engine(starts, cycleLength: 35);
      expect(e.cycleLengths.length, 9);
      expect(e.avgCycle, 28);
    });

    test('ignores implausible cycle lengths', () {
      final e = engine([
        DateTime(2026, 1, 1),
        DateTime(2026, 1, 11), // 10 days: too short, ignored
        DateTime(2026, 2, 8), // 28 days
        DateTime(2026, 5, 9), // 90 days: missed logging, ignored
        DateTime(2026, 6, 8), // 30 days
      ]);
      expect(e.cycleLengths, [28, 30]);
      expect(e.avgCycle, 29);
    });

    test('keeps the 15 and 60 day boundaries', () {
      expect(
        engine([DateTime(2026, 1, 1), DateTime(2026, 1, 16)]).cycleLengths,
        [15],
      );
      expect(
        engine([DateTime(2026, 1, 1), DateTime(2026, 3, 2)]).cycleLengths,
        [60],
      );
      expect(
        engine([DateTime(2026, 1, 1), DateTime(2026, 1, 15)]).cycleLengths,
        isEmpty,
      );
    });

    test('ignores a start logged twice', () {
      final e = engine([
        DateTime(2026, 1, 1),
        DateTime(2026, 1, 1, 18),
        DateTime(2026, 1, 31),
      ]);
      expect(e.cycleLengths, [30]);
    });
  });

  group('predictions', () {
    test('nextPeriod and nextOvulation from one start', () {
      final e = engine([DateTime(2026, 1, 1)]);
      expect(e.nextPeriod, DateTime(2026, 1, 29));
      expect(e.nextOvulation, DateTime(2026, 1, 15));
    });

    test('nextPeriod uses the logged average', () {
      final e = engine([
        DateTime(2026, 1, 1),
        DateTime(2026, 1, 31),
        DateTime(2026, 3, 2),
      ]);
      expect(e.nextPeriod, DateTime(2026, 4, 1));
    });

    test('no data gives no predictions', () {
      final e = engine([]);
      expect(e.nextPeriod, isNull);
      expect(e.nextOvulation, isNull);
      expect(e.cycleDay(DateTime(2026, 1, 1)), isNull);
      expect(e.daysUntilNext(DateTime(2026, 1, 1)), isNull);
      expect(e.phase(DateTime(2026, 1, 1)), isNull);
      expect(e.typeOf(DateTime(2026, 1, 1)), DayType.none);
    });
  });

  group('typeOf', () {
    final e = engine([DateTime(2026, 1, 1)]);

    test('logged period days', () {
      expect(e.typeOf(DateTime(2026, 1, 1)), DayType.period);
      expect(e.typeOf(DateTime(2026, 1, 5)), DayType.period);
      expect(e.typeOf(DateTime(2026, 1, 6)), DayType.none);
      expect(e.typeOf(DateTime(2025, 12, 31)), DayType.none);
    });

    test('predicted period days', () {
      expect(e.typeOf(DateTime(2026, 1, 29)), DayType.predictedPeriod);
      expect(e.typeOf(DateTime(2026, 2, 2)), DayType.predictedPeriod);
      expect(e.typeOf(DateTime(2026, 2, 3)), DayType.none);
      // Second predicted cycle.
      expect(e.typeOf(DateTime(2026, 2, 26)), DayType.predictedPeriod);
    });

    test('ovulation is 14 days before the next start', () {
      expect(e.typeOf(DateTime(2026, 1, 15)), DayType.ovulation);
      expect(e.typeOf(DateTime(2026, 2, 12)), DayType.ovulation);
    });

    test('fertile window is 5 days before to 1 day after ovulation', () {
      expect(e.typeOf(DateTime(2026, 1, 9)), DayType.none);
      expect(e.typeOf(DateTime(2026, 1, 10)), DayType.fertile);
      expect(e.typeOf(DateTime(2026, 1, 14)), DayType.fertile);
      expect(e.typeOf(DateTime(2026, 1, 16)), DayType.fertile);
      expect(e.typeOf(DateTime(2026, 1, 17)), DayType.none);
    });

    test('ignores the time of day', () {
      expect(e.typeOf(DateTime(2026, 1, 15, 23, 59)), DayType.ovulation);
    });
  });

  group('cycleDay and daysUntilNext', () {
    final e = engine([DateTime(2026, 1, 1)]);

    test('cycleDay is 1-based', () {
      expect(e.cycleDay(DateTime(2026, 1, 1)), 1);
      expect(e.cycleDay(DateTime(2026, 1, 10, 22)), 10);
      expect(e.cycleDay(DateTime(2025, 12, 31)), isNull);
    });

    test('daysUntilNext counts down to the next period', () {
      expect(e.daysUntilNext(DateTime(2026, 1, 1)), 28);
      expect(e.daysUntilNext(DateTime(2026, 1, 29)), 0);
    });

    test('daysUntilNext is negative when the period is late', () {
      expect(e.daysUntilNext(DateTime(2026, 1, 30)), -1);
      expect(e.daysUntilNext(DateTime(2026, 2, 5)), -7);
      expect(e.cycleDay(DateTime(2026, 2, 5)), 36);
    });
  });

  group('phase and variability', () {
    test('phase follows the cycle', () {
      final e = engine([DateTime(2026, 1, 1)]);
      expect(e.phase(DateTime(2026, 1, 2)), Phase.menstruation);
      expect(e.phase(DateTime(2026, 1, 7)), Phase.follicular);
      expect(e.phase(DateTime(2026, 1, 12)), Phase.fertile);
      expect(e.phase(DateTime(2026, 1, 15)), Phase.ovulation);
      expect(e.phase(DateTime(2026, 1, 20)), Phase.luteal);
    });

    test('variability needs 3 cycles', () {
      expect(
        engine([
          DateTime(2026, 1, 1),
          DateTime(2026, 1, 29),
          DateTime(2026, 2, 26),
        ]).variability,
        isNull,
      );
    });

    test('variability is 0 for identical cycles and grows with spread', () {
      final regular = [DateTime(2026, 1, 1)];
      for (var i = 0; i < 3; i++) {
        regular.add(addDays(regular.last, 28));
      }
      expect(engine(regular).variability, 0);

      final irregular = [DateTime(2026, 1, 1)];
      for (final len in [24, 32, 24, 32]) {
        irregular.add(addDays(irregular.last, len));
      }
      expect(engine(irregular).variability, closeTo(4, 0.0001));
    });
  });
}
