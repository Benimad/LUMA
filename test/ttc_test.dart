import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/ttc.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

TtcStatus at(int daysAgo, [Map<String, DayLog> logs = const {}]) => ttcStatus(
  engine: CycleEngine(
    starts: [addDays(today, -daysAgo)],
    cycleLength: 28,
    periodLength: 5,
  ),
  logs: logs,
  today: today,
);

Map<String, Object> ttcPrefs(int daysAgo, {Map<String, DayLog>? logs}) => {
  'onboarded': true,
  'goal': 'Trying to conceive',
  'starts': [dateKey(addDays(today, -daysAgo))],
  if (logs != null)
    'logs': jsonEncode(logs.map((k, v) => MapEntry(k, v.toJson()))),
};

Future<AppState> pump(WidgetTester tester, Map<String, Object> prefs) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefs);
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

Future<void> reveal(WidgetTester tester, Finder f) async {
  await tester.scrollUntilVisible(
    f,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
  await tester.pumpAndSettle();
}

void main() {
  group('moments through a 28-day cycle', () {
    test('before, during, after the window, then test now', () {
      expect((at(5).moment, at(5).days), (TtcMoment.beforeWindow, 4));
      expect(at(12).moment, TtcMoment.fertile);
      expect((at(20).moment, at(20).days), (TtcMoment.waitForTest, 8));
      expect(at(30).moment, TtcMoment.testNow);
    });

    test('ovulation tests are counted, a positive pregnancy test wins', () {
      final d = addDays(today, -2);
      final s = at(12, {
        dateKey(addDays(today, -3)): DayLog(ovulationTest: 'Negative'),
        dateKey(d): DayLog(ovulationTest: 'Positive'),
      });
      expect(s.ovulationTests, 2);
      expect(s.lastPositiveLh, d);
      expect(
        at(25, {dateKey(today): DayLog(pregnancyTest: 'Faint line')}).moment,
        TtcMoment.positive,
      );
    });

    test('the strip reader maps darkness to a result', () {
      expect(ovulationResultFor(0.1), 'Negative');
      expect(ovulationResultFor(0.6), 'Unclear');
      expect(ovulationResultFor(0.95), 'Positive');
    });
  });

  testWidgets('Today counts down to a reliable pregnancy test', (tester) async {
    await pump(tester, ttcPrefs(20));
    await reveal(tester, find.text('Time for a pregnancy test in 8 days'));
    expect(find.text('Log pregnancy test'), findsOneWidget);
  });

  testWidgets('a positive test switches to pregnancy mode', (tester) async {
    final state = await pump(
      tester,
      ttcPrefs(30, logs: {dateKey(today): DayLog(pregnancyTest: 'Positive')}),
    );
    final button = find.text('Switch to pregnancy mode');
    await reveal(tester, button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(state.goal, 'Follow my pregnancy');
    expect(find.text('Select your pregnancy week'), findsOneWidget);
  });

  testWidgets('reading the strip fills the ovulation result', (tester) async {
    await pump(tester, ttcPrefs(12));
    await tester.tap(find.text('Log test'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Read my strip'));
    await tester.pumpAndSettle();
    expect(find.text('Read your ovulation test'), findsOneWidget);
    final slider = find.byType(Slider);
    await tester.drag(slider, const Offset(400, 0));
    await tester.pumpAndSettle();
    expect(find.textContaining('As dark or darker: positive'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Read your ovulation test'), findsNothing);
  });
}
