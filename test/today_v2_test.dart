import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/today/presentation/widgets/ask_bubble.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_insights.dart';
import 'package:cycle_app/features/today/presentation/widgets/my_cycles_card.dart';
import 'package:cycle_app/l10n/generated/app_localizations_en.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());
final l = AppLocalizationsEn();

Future<AppState> load(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  return AppState.load(await PreferencesAppRepository.create());
}

Future<AppState> pumpApp(WidgetTester tester, Map<String, Object> prefs) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final state = await load(prefs);
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

void main() {
  group('logic', () {
    test(
      'ask bubble follows a logged symptom, then the period, then default',
      () async {
        final s = await load({
          'onboarded': true,
          'starts': [dateKey(addDays(today, -2))],
          'logs': jsonEncode({
            dateKey(today): DayLog(symptoms: {'Cramps'}).toJson(),
          }),
        });
        final p = askPromptFor(l, s, today: today, periodDay: 3);
        expect(p.text, 'Cramps today? Ask Petaly why');
        expect(p.question, contains('Cramps'));

        final s2 = await load({'onboarded': true});
        expect(
          askPromptFor(l, s2, today: today, periodDay: 3).text,
          'Day 3 of your period? Ask Petaly what helps',
        );
        expect(
          askPromptFor(l, s2, today: today, periodDay: null).question,
          l.askSuggestToday,
        );
      },
    );

    test('pregnancy chance is an estimate from the day type', () {
      expect(chanceFor(DayType.ovulation), PregnancyChance.high);
      expect(chanceFor(DayType.fertile), PregnancyChance.medium);
      expect(chanceFor(DayType.period), PregnancyChance.low);
      expect(chanceFor(DayType.none), PregnancyChance.low);
    });

    test('fertile stories end on the "not contraception" slide', () {
      final stories = storiesFor(
        l,
        phase: Phase.fertile,
        dayType: DayType.fertile,
        showChance: true,
      );
      expect(stories, hasLength(2));
      expect(
        stories.first.slides.last.body,
        contains('not a form of contraception'),
      );
      expect(stories.last.badge, 'Medium');
      expect(
        storiesFor(l, phase: null, dayType: DayType.none, showChance: true),
        isEmpty,
      );
    });

    test('usual ranges', () {
      expect(cycleInRange(28), isTrue);
      expect(cycleInRange(20), isFalse);
      expect(cycleInRange(36), isFalse);
      expect(periodInRange(5), isTrue);
      expect(periodInRange(8), isFalse);
    });
  });

  group('Today v2', () {
    testWidgets('a phase story opens, steps through and offers Ask Petaly', (
      tester,
    ) async {
      await pumpApp(tester, {
        'onboarded': true,
        'starts': [dateKey(addDays(today, -5))],
      });
      expect(find.text('Ask Petaly why'), findsOneWidget);

      final card = find.text('Symptoms to expect');
      // The row sits below the fold, and the phase stories come after
      // the recap and the three body cards.
      final row = find.byKey(const ValueKey('daily-insights-row'));
      await tester.scrollUntilVisible(
        row,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.scrollUntilVisible(
        card,
        200,
        scrollable: find
            .descendant(of: row, matching: find.byType(Scrollable))
            .first,
      );
      // Centre it: ensureVisible leaves it under the tab bar.
      await Scrollable.ensureVisible(tester.element(card), alignment: 0.5);
      await tester.pumpAndSettle();
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.text('Energy coming back'), findsOneWidget);
      expect(find.text('Ask Petaly about it'), findsOneWidget); // faded out
      for (var i = 0; i < 2; i++) {
        await tester.tapAt(const Offset(380, 500));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text('Ask Petaly about it'));
      await tester.pumpAndSettle();
      expect(find.text('Ask Petaly'), findsOneWidget);
    });

    testWidgets('one tap on a mood logs it for today, a second removes it', (
      tester,
    ) async {
      final state = await pumpApp(tester, {
        'onboarded': true,
        'starts': [dateKey(addDays(today, -5))],
      });
      final calm = find.bySemanticsLabel('Calm');
      await tester.scrollUntilVisible(
        calm,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await Scrollable.ensureVisible(tester.element(calm), alignment: 0.5);
      await tester.pumpAndSettle();
      await tester.tap(calm);
      await tester.pumpAndSettle();
      expect(state.logFor(today)?.moods, contains('calm'));
      expect(find.text('Saved for today'), findsOneWidget);
      await tester.tap(calm);
      await tester.pumpAndSettle();
      expect(state.logFor(today)?.moods ?? const <String>{}, isEmpty);
    });

    testWidgets('My cycles shows the last cycle with its range mark', (
      tester,
    ) async {
      await pumpApp(tester, {
        'onboarded': true,
        'starts': [dateKey(addDays(today, -33)), dateKey(addDays(today, -5))],
      });
      final title = find.text('My cycles');
      await tester.scrollUntilVisible(
        title,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('28 days'), findsOneWidget);
      expect(find.text('NORMAL'), findsWidgets);
    });

    testWidgets('My cycles invites to log past periods when there is one', (
      tester,
    ) async {
      await pumpApp(tester, {
        'onboarded': true,
        'starts': [dateKey(addDays(today, -5))],
      });
      final button = find.text('Log past periods');
      await tester.scrollUntilVisible(
        button,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text('Year'), findsOneWidget); // the Calendar tab
    });
  });
}
