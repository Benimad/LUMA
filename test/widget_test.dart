import 'package:cycle_app/data/repositories/preferences_app_repository.dart';

import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/main.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:flutter/material.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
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
      // The 7-day programs sit above the library: scroll to the guide.
      final guide = find.text('Read your cycle calendar');
      await tester.scrollUntilVisible(
        guide,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await Scrollable.ensureVisible(tester.element(guide), alignment: 0.5);
      await tester.pumpAndSettle();
      await tester.tap(guide);
      await tester.pumpAndSettle();
      expect(find.textContaining('The date you record'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      // Back in the library, where it was left.
      expect(find.text('Read your cycle calendar'), findsOneWidget);
    });

    testWidgets('the last card on Today clears the bottom navigation', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));
      await scrollToEnd(tester);

      final navTop = tester.getTopLeft(find.byType(LumaTabBar)).dy;
      final lastRow = tester.getBottomLeft(find.text('Cycle history')).dy;
      expect(lastRow, lessThan(navTop));
    });

    testWidgets('Cycle history opens the Insights tab', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      await scrollToEnd(tester);

      await tester.tap(find.text('Cycle history'));
      await tester.pumpAndSettle();

      expect(find.text('Insights'), findsNWidgets(2)); // nav label + title
      expect(find.text('BASED ON 1 CYCLE YOU LOGGED'), findsOneWidget);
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

    testWidgets('a bit late but inside the window: any day now', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(30));

      expect(find.text('Period may start any day now'), findsOneWidget);
      expect(find.textContaining('2 days past the estimate'), findsOneWidget);
    });

    testWidgets('late period past the window says so in plain words', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(33));

      expect(
        find.text('Period is 5 days later than estimated'),
        findsOneWidget,
      );
    });

    testWidgets('next period card shows the window and how sure it is', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.scrollUntilVisible(
        find.text('Next period'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Learning'), findsOneWidget);
      expect(find.textContaining('Most likely'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('How we estimate'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      // Centre the link, clear of the floating tab bar.
      await Scrollable.ensureVisible(
        tester.element(find.text('How we estimate')),
        alignment: 0.5,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('How we estimate'));
      await tester.pumpAndSettle();
      expect(find.text('A window, not one day'), findsOneWidget);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
    });

    testWidgets('logging a start says how far it was from the estimate', (
      tester,
    ) async {
      await pumpApp(tester, startedDaysAgo(26)); // estimate: in 2 days
      await tester.scrollUntilVisible(
        find.text('Log period start'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Log period start'));
      await tester.pumpAndSettle();
      expect(find.text('When did your period start?'), findsOneWidget);
      await tester.tap(find.text('Save')); // today is selected
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Saved. It came 2 days earlier than estimated. Predictions updated.',
        ),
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
      expect(find.widgetWithText(LogChip, 'Low'), findsOneWidget);
    });
  });

  group('day sheet', () {
    testWidgets('chips are 40 high and saving a mood works', (tester) async {
      final state = await pumpApp(tester, startedDaysAgo(5));

      await tester.tap(find.text('Log how today feels'));
      await tester.pumpAndSettle();

      final chip = find.widgetWithText(LogChip, 'Calm');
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
    testWidgets('next period summary respects energy and pregnancy modes', (
      tester,
    ) async {
      final state = await pumpApp(tester, startedDaysAgo(5));
      tester.view.physicalSize = const Size(430, 2000);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();
      expect(find.text('Next period'), findsOneWidget);
      await state.updatePlanPreferences(useEnergy: true);
      await tester.pumpAndSettle();
      expect(find.text('Next period'), findsNothing);
      await state.updatePlanPreferences(useEnergy: false);
      await state.changeGoal('Follow my pregnancy');
      await tester.pumpAndSettle();
      expect(find.text('Next period'), findsNothing);
    });

    testWidgets('grid and legend sit in one card', (tester) async {
      await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();

      final card = find.ancestor(
        of: find.byType(TableCalendar<dynamic>),
        matching: find.byKey(const ValueKey('calendar-card')),
      );
      expect(card, findsOneWidget);
      for (final label in [
        'Period',
        'Predicted',
        'Fertile',
        'Ovulation',
        'Predicted days, fertile window and ovulation are estimates.',
      ]) {
        expect(
          find.descendant(of: card, matching: find.text(label)),
          findsOneWidget,
          reason: label,
        );
      }
      // The hint sits under the day card now: scroll the page (not the
      // month pager inside the card).
      final page = find.byWidget(
        tester.widget<Scrollable>(
          find.ancestor(of: card, matching: find.byType(Scrollable)).first,
        ),
      );
      final position = tester.state<ScrollableState>(page).position;
      position.jumpTo(position.maxScrollExtent);
      await tester.pumpAndSettle();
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
      expect(find.text('Fertile'), findsOneWidget);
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
      // The tile says "Period"; its full name is read out and shown on tap.
      expect(
        find.bySemanticsLabel(RegExp(r'^Period length \(setting\): ')),
        findsOneWidget,
      );
      expect(find.text('Your cycles'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Log your symptoms for a few days to see patterns.'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.text('Log your symptoms for a few days to see patterns.'),
        findsOneWidget,
      );
      // Symptoms and moods share one card: switch to Moods.
      await Scrollable.ensureVisible(
        tester.element(find.text('Moods')),
        alignment: 0.5,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Moods'));
      await tester.pumpAndSettle();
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

    testWidgets('summary, trend, history, symptoms, moods and report', (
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
      // "Your typical cycle": the three numbers live in ONE card.
      final summary = find.ancestor(
        of: find.text('Your typical cycle'),
        matching: find.byType(LumaCard),
      );
      expect(summary, findsOneWidget);
      for (final label in [
        'Average cycle length: 30 days',
        'Average period length: 3 days', // measured from flow logs
        'Cycle length variation: – Needs 3 cycles',
      ]) {
        expect(
          find.descendant(of: summary, matching: find.bySemanticsLabel(label)),
          findsOneWidget,
          reason: label,
        );
      }
      expect(
        find.text('Your last 2 complete cycles were within the usual range.'),
        findsOneWidget,
      );
      // "30 days": the two finished cycle rows (the average is a tile).
      await tester.scrollUntilVisible(
        find.text('Your cycles'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('30 days'), findsNWidgets(2));
      expect(find.text('Day 6 so far'), findsOneWidget); // the current cycle
      // Free: the feelings chart is the user's own, blurred under a lock.
      final unlock = find.text('See with Premium');
      await tester.scrollUntilVisible(
        unlock,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('When your feelings show up'), findsOneWidget);
      final moods = find.text('Moods');
      await tester.scrollUntilVisible(
        moods,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await Scrollable.ensureVisible(tester.element(moods), alignment: 0.5);
      await tester.pumpAndSettle();
      expect(find.text('Cramps'), findsWidgets);
      await tester.tap(moods);
      await tester.pumpAndSettle();
      expect(find.text('Calm'), findsWidgets);
      expect(find.text('Low'), findsWidgets); // stored as 'sad'
      await tester.scrollUntilVisible(
        find.text('Report for a doctor'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Report for a doctor'), findsOneWidget);
    });
  });

  group('settings', () {
    Future<AppState> openSettings(WidgetTester tester) async {
      final state = await pumpApp(tester, startedDaysAgo(5));
      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      return state;
    }

    /// Taps a row (scrolling the page to it first) and settles.
    Future<void> openRow(WidgetTester tester, String label) async {
      await tester.scrollUntilVisible(find.text(label), 200);
      await Scrollable.ensureVisible(
        tester.element(find.text(label)),
        alignment: 0.5,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    testWidgets('Flo-style layout: profile, modes, sections, footer', (
      tester,
    ) async {
      final state = await openSettings(tester);
      expect(find.text('View profile'), findsWidgets);
      expect(find.text('Your Petaly experience'), findsOneWidget);
      expect(find.text('Track my cycle'), findsOneWidget);
      expect(find.text('Follow my pregnancy'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Reminders'), 200);
      expect(find.text('All off'), findsOneWidget); // nothing on by default
      expect(find.text('Reduce transparency'), findsNothing);
      await scrollToEnd(tester);
      expect(find.text('Your data is protected'), findsOneWidget);
      expect(
        find.text('Petaly 1.0.0 · Your entries are stored on this device.'),
        findsOneWidget,
      );
      expect(state.onboarded, isTrue);
    });

    testWidgets('Cycle and ovulation holds the default lengths', (
      tester,
    ) async {
      final state = await openSettings(tester);
      await openRow(tester, 'Cycle and ovulation');
      // Section headings are upper case, like the other Settings pages.
      expect(find.text('DEFAULT CYCLE LENGTH'), findsOneWidget);
      expect(find.text('PERIOD LENGTH'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('More days').first);
      await tester.pumpAndSettle();
      expect(state.cycleLength, 29);
    });

    testWidgets('a mode card switches the app mode', (tester) async {
      final state = await openSettings(tester);
      await tester.tap(find.text('Trying to conceive'));
      await tester.pumpAndSettle();
      expect(state.goal, 'Trying to conceive');
      expect(find.text('Now: Trying to conceive'), findsOneWidget);
    });

    testWidgets('profile: avatar and name are saved', (tester) async {
      final state = await openSettings(tester);
      await tester.tap(find.text('View profile').last);
      await tester.pumpAndSettle();
      expect(find.text('Profile'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('rose'));
      await tester.pumpAndSettle();
      expect(state.avatar, 'rose');
      await tester.enterText(find.byType(TextField), 'Sam');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(state.displayName, 'Sam');
      expect(find.text('Lifestyle'.toUpperCase()), findsOneWidget);
    });

    testWidgets('privacy page: data stays local; delete asks first', (
      tester,
    ) async {
      final state = await openSettings(tester);
      await openRow(tester, 'Privacy & data');
      expect(find.text('Your data stays on this phone'), findsOneWidget);
      expect(find.text('Export my data'), findsOneWidget);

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
      expect(find.text('Get Started'), findsOneWidget);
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
