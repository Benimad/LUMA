import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/domain/services/trial_reminder.dart';
import 'package:cycle_app/features/settings/presentation/settings_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost;
import 'package:shared_preferences/shared_preferences.dart';

/// Settings with the app's language wiring (locale follows AppState).
Future<AppState> _pumpSettings(WidgetTester tester, String? locale) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'starts': [dateKey(addDays(dateOnly(DateTime.now()), -5))],
    'locale': ?locale,
  });
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(
    ListenableBuilder(
      listenable: state,
      builder: (context, _) => MaterialApp(
        theme: buildAppTheme(),
        locale: state.localeCode == null ? null : Locale(state.localeCode!),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => GlassHost(child: child!),
        home: SettingsScreen(state: state),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return state;
}

void main() {
  testWidgets('Settings in French shows translated rows', (tester) async {
    final state = await _pumpSettings(tester, 'fr');
    expect(state.localeCode, 'fr');
    expect(find.text('Réglages'), findsOneWidget);
    expect(find.text('Votre expérience Petaly'), findsOneWidget);
    expect(find.text('Voir le profil'), findsWidgets);
    await tester.scrollUntilVisible(find.text('Rappels'), 200);
    expect(find.text('Tous désactivés'), findsOneWidget);
    expect(find.text('Cycle et ovulation'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Restaurer les achats'), 200);
    await tester.scrollUntilVisible(
      find.text('Vos données sont protégées'),
      200,
    );
    expect(find.text('Settings'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('choosing a language in the sheet switches the app text', (
    tester,
  ) async {
    final state = await _pumpSettings(tester, null);
    expect(find.text('Settings'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Language'), 200);
    // The glass sheet keeps repainting, so pump frames instead of settling.
    Future<void> frames() async {
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await tester.tap(find.text('Language'));
    await frames();
    await tester.tap(find.text('Deutsch'));
    await frames();
    expect(state.localeCode, 'de');
    expect(find.text('Sprache'), findsOneWidget);
    expect(find.text('Einheiten'), findsOneWidget);
    // Back to the top, where the page title is.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await frames();
    expect(find.text('Einstellungen'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);
  });

  group('notifications', () {
    final now = DateTime(2026, 12, 1, 12);
    final engine = CycleEngine(
      starts: [addDays(dateOnly(now), -30), addDays(dateOnly(now), -2)],
      cycleLength: 28,
      periodLength: 5,
    );
    ReminderTexts textsFor(String code) =>
        reminderTextsOf(lookupAppLocalizations(Locale(code)));

    test('the planner speaks French for fr', () {
      final r = planReminders(
        settings: const ReminderSettings(periodSoon: true, discreet: false),
        engine: engine,
        goal: 'Track my cycle',
        energyMode: false,
        now: now,
        texts: textsFor('fr'),
      ).single;
      expect(r.title, 'Vos règles pourraient bientôt commencer');
      expect(
        r.body,
        contains('Elles pourraient commencer dans environ 2 jours'),
      );
      final trial = planTrialReminder(
        trialEndsAt: now.add(const Duration(days: 7)),
        allowed: true,
        discreet: false,
        now: now,
        texts: textsFor('fr'),
      )!;
      expect(trial.title, 'Votre essai gratuit se termine dans 2 jours');
    });

    test('discreet text has no period, fertility or pill words', () {
      final forbidden = {
        'en': RegExp('period|fertil|pill|ovulat', caseSensitive: false),
        'fr': RegExp('règles|fertil|pilule|ovulat', caseSensitive: false),
        'es': RegExp('regla|fértil|píldora|ovulac', caseSensitive: false),
        'de': RegExp('period|fruchtbar|pille|eisprung', caseSensitive: false),
        'it': RegExp('mestru|fertil|pillola|ovulaz', caseSensitive: false),
        'nb': RegExp(r'\bmens|fruktbar|pille|eggløsning', caseSensitive: false),
        'ar': RegExp('الدورة|دورت|الخصوبة|حبوب|حبة|حبت|الإباضة'),
      };
      expect(forbidden.keys, supportedLanguageCodes);
      for (final code in supportedLanguageCodes) {
        final texts = textsFor(code);
        final plan = [
          ...planReminders(
            settings: const ReminderSettings(
              periodSoon: true,
              periodStart: true,
              fertile: true,
              pill: true,
              dailyLog: true,
            ),
            engine: engine,
            goal: 'Track my cycle',
            energyMode: false,
            now: now,
            texts: texts,
          ),
          planTrialReminder(
            trialEndsAt: now.add(const Duration(days: 7)),
            allowed: true,
            discreet: true,
            now: now,
            texts: texts,
          )!,
        ];
        expect(plan, hasLength(6), reason: code);
        for (final r in plan) {
          expect(r.title, 'Petaly', reason: '$code $r');
          expect(
            forbidden[code]!.hasMatch(r.body),
            isFalse,
            reason: '$code $r',
          );
        }
      }
    });
  });
}
