import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/cycle_recap.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_insights.dart';
import 'package:cycle_app/l10n/generated/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

final today = dateOnly(DateTime.now());

CycleEngine engine(List<int> startsAgo) => CycleEngine(
  starts: startsAgo.map((d) => addDays(today, -d)).toList(),
  cycleLength: 28,
  periodLength: 5,
);

void main() {
  test('the finished cycle: length, period, logged days, tops', () {
    final e = engine([32, 3]); // a 29-day cycle, new one 3 days old
    final s = addDays(today, -32);
    final logs = {
      for (var i = 0; i < 4; i++)
        dateKey(addDays(s, i)): DayLog(
          flow: 2,
          symptoms: {'Cramps'},
          moods: {'calm'},
        ),
      dateKey(addDays(s, 20)): DayLog(symptoms: {'Acne'}, moods: {'calm'}),
      dateKey(addDays(s, 21)): DayLog(),
    };
    final r = cycleRecap(engine: e, logs: logs, today: today)!;
    expect(r.length, 29);
    expect(r.periodDays, 4);
    expect(r.loggedDays, 5); // the empty log does not count
    expect((r.topSymptom, r.topSymptomCount), ('Cramps', 4));
    expect(r.topMood, 'calm');

    final slides = recapStory(AppLocalizationsEn(), r).slides;
    expect(slides.first.title, 'Your cycle lasted 29 days');
    expect(slides.map((s) => s.title), contains('Most logged: Cramps'));
    expect(slides.last.title, 'Ready for a new cycle');
  });

  test('only during the first days of the new cycle, with a past cycle', () {
    expect(
      cycleRecap(engine: engine([3]), logs: const {}, today: today),
      isNull,
    );
    expect(
      cycleRecap(engine: engine([40, 12]), logs: const {}, today: today),
      isNull,
    );
    final r = cycleRecap(
      engine: engine([31, 2]),
      logs: const {},
      today: today,
    )!;
    expect(r.periodDays, isNull);
    expect(
      recapStory(AppLocalizationsEn(), r).slides.map((s) => s.title),
      isNot(contains(startsWith('Your period lasted'))),
    );
  });
}
