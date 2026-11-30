import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'dart:convert';

import 'package:cycle_app/app_state.dart';
import 'package:cycle_app/cycle_engine.dart';
import 'package:cycle_app/main.dart';
import 'package:cycle_app/widgets/luma_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

Future<AppState> pumpApp(WidgetTester tester, Map<String, Object> prefs) async {
  // A phone-sized surface, so the glass chrome has a realistic layout.
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefs);
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

/// Scrolls the first scrollable to its end so nothing sits under the dock.
Future<void> scrollToEnd(WidgetTester tester) async {
  await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
  await tester.pumpAndSettle();
}

Map<String, Object> startedDaysAgo(int days) => {
  'onboarded': true,
  'starts': [dateKey(addDays(dateOnly(DateTime.now()), -days))],
};

void main() {
  group('onboarding', () {
    testWidgets('new user sees onboarding', (tester) async {
      final state = await pumpApp(tester, {});

      expect(state.onboarded, isFalse);
      expect(find.text('Your privacy comes first'), findsOneWidget);
      expect(find.text('Get started'), findsOneWidget);
    });

    Future<void> tapText(WidgetTester tester, String label) async {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    testWidgets('irregular periods start with an energy plan', (tester) async {
      final state = await pumpApp(tester, {});
      await tapText(tester, 'Get started');
      await tester.enterText(find.byType(TextField), 'Sam');
      for (final label in [
        'Continue',
        'Understand my energy',
        'Continue',
        'Irregular',
        'Continue',
        'Skip',
        '10 min',
        'Vegan',
        'Continue',
        'Open Today',
      ]) {
        await tapText(tester, label);
      }
      expect(state.onboarded, isTrue);
      expect(state.periodStarts, isEmpty);
      expect(state.energyMode, isTrue);
      expect(state.moveMinutes, 10);
      expect(state.foodStyle, 'Vegan');
      final restored = await AppState.load(
        await PreferencesAppRepository.create(),
      );
      expect(restored.goal, 'Understand my energy');
      expect(restored.displayName, 'Sam');
    });

    testWidgets('trying to conceive has an optional duration question', (
      tester,
    ) async {
      await pumpApp(tester, {});
      for (final label in [
        'Get started',
        'Skip',
        'Trying to conceive',
        'Continue',
        'Excited',
        'Continue',
        'No rush, just learning',
        'Continue',
        '3 to 6 months',
        'Continue',
      ]) {
        await tapText(tester, label);
      }
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<ListTile>(find.widgetWithText(ListTile, '3 to 6 months'))
            .selected,
        isTrue,
      );
      for (final label in [
        'Continue',
        'Irregular',
        'Continue',
        'Skip',
        'Continue',
        'Open Today',
      ]) {
        await tapText(tester, label);
      }
      final restored = await AppState.load(
        await PreferencesAppRepository.create(),
      );
      expect(restored.goal, 'Trying to conceive');
      expect(restored.tryingDuration, '3 to 6 months');
      expect(restored.tryingFeeling, 'Excited');
      expect(restored.tryingTiming, 'No rush, just learning');
    });

    testWidgets('back preserves selected goal', (tester) async {
      await pumpApp(tester, {});
      for (final label in [
        'Get started',
        'Skip',
        'Track my cycle',
        'Continue',
      ]) {
        await tapText(tester, label);
      }
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widgetList<Semantics>(
              find.ancestor(
                of: find.text('Track my cycle'),
                matching: find.byType(Semantics),
              ),
            )
            .any((node) => node.properties.selected == true),
        isTrue,
      );
    });

    testWidgets('irregular periods can be recorded without predictions', (
      tester,
    ) async {
      final state = await pumpApp(tester, {});
      for (final label in [
        'Get started',
        'Skip',
        'Track my cycle',
        'Continue',
        'Irregular',
        'Continue',
        'Use today',
        'Continue',
        'Continue',
        'Open Today',
      ]) {
        await tapText(tester, label);
      }
      expect(state.periodStarts, [dateOnly(DateTime.now())]);
      expect(state.energyMode, isTrue);
      expect(state.engine.nextPeriod, isNull);
      final restored = await AppState.load(
        await PreferencesAppRepository.create(),
      );
      expect(restored.periodStarts, state.periodStarts);
      expect(restored.engine.nextPeriod, isNull);
    });

    testWidgets('pregnancy setup can skip a due date', (tester) async {
      final state = await pumpApp(tester, {});
      for (final label in [
        'Get started',
        'Skip',
        'Follow my pregnancy',
        'Continue',
      ]) {
        await tapText(tester, label);
      }
      expect(find.text('When is your due date?'), findsOneWidget);
      for (final label in ['Skip', 'Open Today']) {
        await tapText(tester, label);
      }
      expect(state.goal, 'Follow my pregnancy');
      expect(state.dueDate, isNull);
      expect(state.periodStarts, isEmpty);
    });

    testWidgets('regular periods can start with a real date', (tester) async {
      final state = await pumpApp(tester, {});
      for (final label in [
        'Get started',
        'Skip',
        'Track my cycle',
        'Continue',
        'Regular',
        'Continue',
        'Use today',
        'Continue',
        'Continue',
        'Open Today',
      ]) {
        await tapText(tester, label);
      }
      expect(state.onboarded, isTrue);
      expect(state.energyMode, isFalse);
      expect(state.periodStarts, hasLength(1));
      // The floating glass pill replaced the stock NavigationBar.
      expect(find.byType(NavigationBar), findsNothing);
      for (final tab in ['Today', 'Calendar', 'Insights']) {
        expect(find.text(tab), findsOneWidget);
      }
    });
  });

  group('shell', () {
    testWidgets('Messages opens the local journal and calendar', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.text('Messages'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Your daily check-in'));
      await tester.pumpAndSettle();
      expect(find.text('Save day'), findsOneWidget);
      await tester.ensureVisible(find.text('Save day'));
      await tester.tap(find.text('Save day'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Your cycle calendar'));
      await tester.pumpAndSettle();
      expect(find.text('Year'), findsOneWidget);
    });

    testWidgets('Advice opens a local guide and returns to the library', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.text('Advice'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Read your cycle calendar'));
      await tester.pumpAndSettle();
      expect(find.textContaining('The date you record'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Daily advice'), findsOneWidget);
    });

    testWidgets('the last card on Today clears the bottom navigation', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));
      await scrollToEnd(tester);

      final navTop = tester.getTopLeft(find.byType(BottomNavigationBar)).dy;
      final lastRow = tester.getBottomLeft(find.text('Cycle history')).dy;
      expect(lastRow, lessThan(navTop));
    });

    testWidgets('Cycle history opens the Insights tab', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      await scrollToEnd(tester);

      await tester.tap(find.text('Cycle history'));
      await tester.pumpAndSettle();

      expect(find.text('Insights'), findsNWidgets(2)); // nav label + title
      expect(find.text('Average cycle'), findsOneWidget);
    });
  });

  group('today', () {
    testWidgets('mid-cycle: estimate copy, no old fertility lines', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));

      expect(find.text('Period may start in 23 days'), findsOneWidget);
      expect(find.textContaining('Estimated for'), findsOneWidget);
      expect(find.text('Estimate'), findsOneWidget);
      expect(find.text('Log how today feels'), findsOneWidget);
      expect(find.text('Day'), findsOneWidget);
      expect(find.text('6'), findsWidgets); // cycle day in the ring
      await tester.scrollUntilVisible(
        find.text('Log period start'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Log period start'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Many people feel more energy now as estrogen rises.'),
        240,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.text('Many people feel more energy now as estrogen rises.'),
        findsOneWidget,
      );

      await scrollToEnd(tester);
      expect(find.text('Fertile window (est.)'), findsOneWidget);
      expect(find.text('Ovulation (est.)'), findsOneWidget);
      expect(
        find.text('Estimates only. Not a method of contraception.'),
        findsOneWidget,
      );
      expect(find.textContaining('Peak fertility'), findsNothing);
      expect(find.textContaining('Chances of getting pregnant'), findsNothing);
    });

    testWidgets('the week strip shows seven days', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      final today = dateOnly(DateTime.now());
      final monday = addDays(today, -(today.weekday - 1));
      for (var i = 0; i < 7; i++) {
        expect(find.text('${addDays(monday, i).day}'), findsWidgets);
      }
    });

    testWidgets('on a period day: day count, no start button', (tester) async {
      await pumpApp(tester, startedDaysAgo(1));

      expect(find.text('Period day 2'), findsOneWidget);
      expect(find.text('Log period start'), findsNothing);
    });

    testWidgets('late period says so in plain words', (tester) async {
      await pumpApp(tester, startedDaysAgo(30));

      expect(
        find.text('Period is 2 days later than estimated'),
        findsOneWidget,
      );
    });

    testWidgets('empty state asks for the last period', (tester) async {
      await pumpApp(tester, {'onboarded': true});

      expect(
        find.text('Add your last period to see your cycle'),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.text('Log period start'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Log period start'), findsOneWidget);
      expect(
        find.text('Estimates only. Not a method of contraception.'),
        findsNothing,
      );
    });

    testWidgets('the mood shortcut opens the day sheet with mood first', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));

      await tester.tap(find.text('Log how today feels'));
      await tester.pumpAndSettle();

      expect(find.text('Save day'), findsOneWidget);
      expect(find.byType(SegmentedButton<int>), findsNothing);
      expect(find.byType(SwitchListTile), findsNothing);
      final mood = tester.getTopLeft(find.text('Mood')).dy;
      final period = tester.getTopLeft(find.text('Period started this day')).dy;
      expect(mood, lessThan(period));
      expect(find.text('Calm'), findsOneWidget);
      expect(find.widgetWithText(FilterChip, 'Low'), findsOneWidget);
    });
  });

  group('day sheet', () {
    testWidgets('chips are 40 high and saving a mood works', (tester) async {
      final state = await pumpApp(tester, startedDaysAgo(5));

      await tester.tap(find.text('Log how today feels'));
      await tester.pumpAndSettle();

      final chip = find.widgetWithText(FilterChip, 'Calm');
      expect(tester.getSize(chip).height, 40);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Save day'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save day'));
      await tester.pumpAndSettle();

      expect(state.logFor(dateOnly(DateTime.now()))?.mood, 'calm');
      expect(find.text('Saved for today.'), findsOneWidget);
    });

    test('mood labels carry no emoji and old keys still work', () {
      final plain = RegExp(r'^[A-Za-z ]+$');
      for (final label in moods.values) {
        expect(plain.hasMatch(label), isTrue, reason: label);
      }
      // The stored key stays 'sad'; it is shown as "Low".
      expect(moodLabel('sad'), 'Low');
      expect(moodLabel('calm'), 'Calm');
      expect(moodLabel('sensitive'), 'Sensitive'); // unknown key falls back
    });
  });

  group('calendar', () {
    testWidgets('grid and legend sit in one card', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();

      final card = find.ancestor(
        of: find.byType(TableCalendar<dynamic>),
        matching: find.byType(LumaCard),
      );
      expect(card, findsOneWidget);
      for (final label in [
        'Period',
        'Predicted period',
        'Fertile window (estimate)',
        'Ovulation (estimate)',
      ]) {
        expect(
          find.descendant(of: card, matching: find.text(label)),
          findsOneWidget,
          reason: label,
        );
      }
      expect(
        find.text("Tap a day to edit it. Future days can't be logged yet."),
        findsOneWidget,
      );
    });

    testWidgets('no data: asks for the last period', (tester) async {
      await pumpApp(tester, {'onboarded': true});
      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();

      expect(
        find.text('Log your last period to see predictions.'),
        findsOneWidget,
      );
      expect(find.text('Fertile window (estimate)'), findsOneWidget);
    });
  });

  group('insights', () {
    testWidgets('explains why there is not enough data', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();

      expect(
        find.text('Log 2 periods to see your cycle length.'),
        findsOneWidget,
      );
      expect(find.text('Open calendar'), findsOneWidget);
      expect(find.text('Period length (setting)'), findsOneWidget);
      expect(find.text('Your cycles'), findsNothing);
      await scrollToEnd(tester);
      expect(
        find.text('Log your symptoms for a few days to see patterns.'),
        findsOneWidget,
      );
      expect(
        find.text('Log your mood for a few days to see patterns.'),
        findsOneWidget,
      );
    });

    testWidgets('Open calendar jumps to the Calendar tab', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open calendar'));
      await tester.pumpAndSettle();

      expect(find.byType(TableCalendar<dynamic>), findsOneWidget);
    });

    testWidgets('shows one stat card, day-dash rows, symptoms and moods', (
      tester,
    ) async {
      final today = dateOnly(DateTime.now());
      final s1 = addDays(today, -65);
      final s2 = addDays(s1, 30);
      final s3 = addDays(s2, 30);
      DayLog log(int flow, String mood, Set<String> symptoms) =>
          DayLog(flow: flow, mood: mood, symptoms: symptoms);
      final logs = {
        dateKey(s3): log(2, 'calm', {'Cramps'}),
        dateKey(addDays(s3, 1)): log(1, 'calm', {'Cramps', 'Fatigue'}),
        dateKey(addDays(s3, 2)): log(1, 'sad', {}),
      };
      await pumpApp(tester, {
        'onboarded': true,
        'starts': [s1, s2, s3].map(dateKey).toList(),
        'logs': jsonEncode(
          logs.map(
            (k, v) => MapEntry(k, {
              'flow': v.flow,
              'mood': v.mood,
              'symptoms': v.symptoms.toList(),
            }),
          ),
        ),
      });

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();

      expect(
        find.text('Log 2 periods to see your cycle length.'),
        findsNothing,
      );
      // The four stat tiles live in ONE card.
      final statCard = find.ancestor(
        of: find.text('Average cycle'),
        matching: find.byType(LumaCard),
      );
      expect(statCard, findsOneWidget);
      for (final label in ['Average period', 'Cycles logged', 'Regularity']) {
        expect(
          find.descendant(of: statCard, matching: find.text(label)),
          findsOneWidget,
          reason: label,
        );
      }
      // "30 days": the average cycle plus the two finished cycle rows.
      expect(find.text('30 days'), findsNWidgets(3));
      expect(find.text('3 days'), findsOneWidget); // measured from flow logs
      expect(find.text('Your cycles'), findsOneWidget);
      expect(find.text('Day 6 so far'), findsOneWidget); // the current cycle
      expect(
        find.text('Each dash is one day. Dark pink dashes are period days.'),
        findsOneWidget,
      );
      await scrollToEnd(tester);
      expect(find.text('Cramps'), findsOneWidget);
      expect(find.text('Calm'), findsOneWidget);
      expect(find.text('Low'), findsOneWidget); // stored as 'sad'
    });
  });

  group('settings', () {
    Future<AppState> openSettings(WidgetTester tester) async {
      final state = await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      return state;
    }

    testWidgets('grouped cards, Reminders is present but disabled', (
      tester,
    ) async {
      await openSettings(tester);

      expect(find.text('Default cycle length'), findsOneWidget);
      expect(find.text('Period length'), findsOneWidget);
      expect(find.text('Reminders'), findsOneWidget);
      expect(find.text('Coming soon'), findsOneWidget);
      expect(find.text('Reduce transparency'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Your data stays on this phone'),
        200,
      );
      expect(find.text('Your data stays on this phone'), findsOneWidget);
      // Nothing to open: the Reminders row has no tap target.
      expect(
        find.ancestor(
          of: find.text('Reminders'),
          matching: find.byType(InkWell),
        ),
        findsNothing,
      );
      await tester.scrollUntilVisible(find.text('Delete all my data'), 200);
      expect(find.text('Delete all my data'), findsOneWidget);
      await scrollToEnd(tester);
      expect(
        find.text('LUMA 1.0.0 · Your entries are stored on this device.'),
        findsOneWidget,
      );
    });

    testWidgets('delete asks first, with the themed dialog copy', (
      tester,
    ) async {
      final state = await openSettings(tester);
      await tester.scrollUntilVisible(find.text('Delete all my data'), 200);
      await tester.ensureVisible(find.text('Delete all my data'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Delete all my data'));
      await tester.pumpAndSettle();
      expect(find.text('Delete everything?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(state.onboarded, isTrue);

      await tester.tap(find.text('Delete all my data'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete everything'));
      await tester.pumpAndSettle();
      expect(state.onboarded, isFalse);
      expect(find.text('Your privacy comes first'), findsOneWidget);
    });
  });

  test('existing preferences still load after the surface update', () async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'reduceTransparency': true,
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
    expect(state.onboarded, isTrue);
    await state.resetAll();
    expect(
      (await AppState.load(await PreferencesAppRepository.create())).onboarded,
      isFalse,
    );
  });
}
