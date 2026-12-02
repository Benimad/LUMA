import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> _load() async {
  SharedPreferences.setMockInitialValues({'onboarded': true});
  final s = await AppState.load(await PreferencesAppRepository.create());
  addTearDown(s.dispose);
  return s;
}

void main() {
  final today = dateOnly(DateTime.now());

  test('a mood saved without flow keeps the logged period', () async {
    final s = await _load();
    await s.addPeriodStart(today);
    // e.g. onboarding's first log, or any caller that only sets a mood.
    await s.saveLog(today, DayLog(moods: {'calm'}, symptoms: {'Cramps'}));
    expect(s.periodStarts, [today]);
    expect(s.isPeriodDay(today), isTrue);
    expect(s.logFor(today)?.moods, {'calm'});
  });

  test('only an explicit "None" removes a period day', () async {
    final s = await _load();
    await s.addPeriodStart(today);
    await s.saveLog(today, DayLog(), periodDay: false);
    expect(s.periodStarts, isEmpty);
  });

  test('the day after logging a start is still a period day (expected)', () {
    final yesterday = addDays(today, -1);
    final e = CycleEngine(
      starts: [yesterday],
      cycleLength: 28,
      periodLength: 5,
      periodDays: [yesterday],
    );
    expect(e.typeOf(today), DayType.predictedPeriod); // shown as expected
    expect(e.phase(today), Phase.menstruation); // Today: "Period day 2"
    expect(e.typeOf(addDays(yesterday, 5)), isNot(DayType.predictedPeriod));
  });
}
