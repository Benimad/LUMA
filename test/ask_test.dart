import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/ask_context.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_pages.dart';
import 'package:cycle_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';

import 'support/ix_finder.dart';

class FakeAsk implements AskService {
  final calls =
      <
        ({
          String question,
          String language,
          Map<String, Object> context,
          int history,
        })
      >[];
  Object? throwThis;
  String? answer;

  @override
  Future<String> ask({
    required String question,
    required String language,
    required Map<String, Object> context,
    List<AskMessage> history = const [],
  }) async {
    calls.add((
      question: question,
      language: language,
      context: context,
      history: history.length,
    ));
    if (throwThis != null) throw throwThis!;
    return answer ?? 'Answer to: $question';
  }

  @override
  Future<String> weeklyReport({
    required String language,
    required Map<String, Object> context,
  }) async => 'Weekly report';
}

final today = dateOnly(DateTime.now());

Future<AppState> loadState(Map<String, Object> extra) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'starts': [dateKey(addDays(today, -5))],
    ...extra,
  });
  return AppState.load(await PreferencesAppRepository.create());
}

Future<void> pumpAsk(
  WidgetTester tester,
  AppState state,
  FakeAsk fake, {
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(430, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => g.GlassHost(child: child!),
      home: AskScreen(state: state, service: fake),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('buildAskContext', () {
    test('sends cycle facts and last-week symptoms, never notes', () {
      final engine = CycleEngine(
        starts: [addDays(today, -5)],
        cycleLength: 28,
        periodLength: 5,
      );
      final logs = {
        dateKey(today): DayLog(
          symptoms: {'Cramps', noSymptoms},
          moods: {'calm'},
          note: 'private note',
        ),
        dateKey(addDays(today, -10)): DayLog(symptoms: {'Acne'}),
      };
      final ctx = buildAskContext(
        engine: engine,
        logs: logs,
        goal: 'Track my cycle',
        energyMode: false,
        today: today,
      );
      expect(ctx['cycleDay'], 6);
      expect(ctx['goal'], 'Track my cycle');
      expect(ctx['phase'], isA<String>());
      expect(ctx['symptoms'], ['Cramps']);
      expect(ctx['moods'], ['Calm']);
      expect(jsonEncode(ctx), isNot(contains('private note')));
      expect(jsonEncode(ctx), isNot(contains('Acne')));
    });

    test('sends cycle history, each day and phase patterns, never private '
        'fields', () {
      final starts = [
        addDays(today, -62),
        addDays(today, -32),
        addDays(today, -3),
      ];
      final engine = CycleEngine(
        starts: starts,
        cycleLength: 28,
        periodLength: 5,
      );
      final logs = {
        dateKey(today): DayLog(
          flow: 2,
          symptoms: {'Cramps'},
          moods: {'sad'},
          other: {'Poor sleep'},
          activity: {'Yoga'},
          water: 5,
          sex: {'Protected sex'},
          weightKg: 61,
          note: 'private note',
          pills: {'My custom pill'},
        ),
        dateKey(addDays(today, -1)): DayLog(symptoms: {'Cramps'}),
        dateKey(addDays(today, -33)): DayLog(symptoms: {'Cramps'}),
        dateKey(addDays(today, -60)): DayLog(moods: {'sad'}),
        dateKey(addDays(today, -59)): DayLog(moods: {'sad'}),
      };
      final ctx = buildAskContext(
        engine: engine,
        logs: logs,
        goal: 'Track my cycle',
        energyMode: false,
        today: today,
      );
      final cycles = ctx['cycles']! as Map<String, Object>;
      expect(cycles['recentLengths'], [30, 29]);
      expect(cycles['lastStartDaysAgo'], 3);
      final days = ctx['days']! as List<Map<String, Object>>;
      expect(days.first['daysAgo'], 0);
      expect(days.first['flow'], 'Medium');
      expect(days.first['moods'], ['Low']);
      expect(days.first['lifestyle'], ['Poor sleep']);
      expect(days.first['water'], 5);
      expect(days, hasLength(2));
      expect(ctx['oftenLogged'], ['Cramps x3']);
      expect(ctx['phasePatterns'], isNotEmpty);
      final all = jsonEncode(ctx);
      for (final secret in [
        'private note',
        'Protected sex',
        '61',
        'My custom pill',
      ]) {
        expect(all, isNot(contains(secret)));
      }
    });

    test('pregnancy mode sends no cycle estimates', () {
      final ctx = buildAskContext(
        engine: CycleEngine(
          starts: [addDays(today, -5)],
          cycleLength: 28,
          periodLength: 5,
        ),
        logs: const {},
        goal: 'Follow my pregnancy',
        energyMode: false,
        today: today,
      );
      expect(ctx.keys, ['goal']);
    });
  });

  group('Ask Petaly screen', () {
    testWidgets('asks for consent once, then answers in her language', (
      tester,
    ) async {
      final state = await loadState({});
      final fake = FakeAsk();
      await pumpAsk(tester, state, fake, locale: const Locale('fr'));

      await tester.tap(find.text('Pourquoi suis-je si fatiguée ?'));
      await tester.pumpAndSettle();
      expect(find.text('Avant votre première question'), findsOneWidget);
      await tester.tap(find.text('Pas maintenant'));
      await tester.pumpAndSettle();
      expect(fake.calls, isEmpty);
      expect(state.aiConsent, isFalse);

      await tester.tap(find.text('Pourquoi suis-je si fatiguée ?'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('J’accepte'));
      await tester.pumpAndSettle();
      expect(state.aiConsent, isTrue);
      expect(fake.calls.single.language, 'fr');
      expect(fake.calls.single.context['cycleDay'], 6);
      expect(
        find.text('Answer to: Pourquoi suis-je si fatiguée ?'),
        findsOneWidget,
      );
      expect(state.asksToday, 1);

      // Follow-up: no second consent, history goes along.
      await tester.enterText(find.byType(TextField), 'Et demain ?');
      // A focused field under GlassHost never settles (LESSONS.md).
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.tap(findIx(Ix.arrowUp));
      await tester.pumpAndSettle();
      expect(fake.calls.last.history, 2);
      expect(find.text('Answer to: Et demain ?'), findsOneWidget);
    });

    testWidgets('a long answer opens at its first line and can scroll', (
      tester,
    ) async {
      final state = await loadState({'aiConsent': true});
      final lines = [for (var i = 1; i <= 40; i++) 'Line $i of the answer.'];
      final fake = FakeAsk()..answer = lines.join('\n');
      await pumpAsk(tester, state, fake);

      await tester.tap(find.text('Why am I so tired?'));
      await tester.pumpAndSettle();
      final answer = find.textContaining('Line 1 of the answer.');
      expect(answer, findsOneWidget);
      // Opens at the start of the answer, not at its end.
      expect(tester.getTopLeft(answer).dy, lessThan(300));

      // A drag on the answer itself scrolls the list (SelectableText
      // swallowed it).
      final list = tester.state<ScrollableState>(find.byType(Scrollable).first);
      final before = list.position.pixels;
      await tester.dragFrom(
        tester.getTopLeft(answer) + const Offset(60, 80),
        const Offset(0, -300),
      );
      await tester.pumpAndSettle();
      expect(list.position.pixels, greaterThan(before));
    });

    testWidgets('errors are shown in plain words and not counted', (
      tester,
    ) async {
      final state = await loadState({'aiConsent': true});
      final fake = FakeAsk()..throwThis = const AskException(AskError.busy);
      await pumpAsk(tester, state, fake);
      await tester.tap(find.text('Why am I so tired?'));
      await tester.pumpAndSettle();
      expect(
        find.text('Lots of questions right now. Try again in a minute.'),
        findsOneWidget,
      );
      expect(state.asksToday, 0);
    });

    testWidgets('free daily limit replaces the input with Premium', (
      tester,
    ) async {
      final state = await loadState({
        'aiConsent': true,
        'askDay': dateKey(today),
        'askCount': freeAsksPerDay,
      });
      final fake = FakeAsk();
      await pumpAsk(tester, state, fake);
      expect(state.canAsk, isFalse);
      expect(find.byType(TextField), findsNothing);
      expect(
        find.text('You’ve used today’s free questions. Come back tomorrow.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Why am I so tired?'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(fake.calls, isEmpty);
    });

    testWidgets('the remaining free questions are shown', (tester) async {
      final state = await loadState({'aiConsent': true});
      await pumpAsk(tester, state, FakeAsk());
      expect(
        find.textContaining('3 free questions left today'),
        findsOneWidget,
      );
    });
  });

  testWidgets('AI consent can be turned off in Privacy & data', (tester) async {
    final state = await loadState({'aiConsent': true});
    tester.view.physicalSize = const Size(430, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => g.GlassHost(child: child!),
        home: PrivacySettingsScreen(state: state),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('go to Google'), findsOneWidget);
    await tester.tap(find.byType(g.GlassSwitch).first);
    await tester.pumpAndSettle();
    expect(state.aiConsent, isFalse);
    expect(find.textContaining('nothing is sent'), findsOneWidget);
  });
}
