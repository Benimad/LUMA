import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/question_screens.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassSwitch;
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> _start(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

Future<void> _tap(WidgetTester tester, String label) async {
  final finder = find.text(label).last;
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _tapAll(WidgetTester tester, List<String> labels) async {
  for (final l in labels) {
    await _tap(tester, l);
  }
}

Finder _pressable(String label) => find.byWidgetPredicate(
  (w) => w is LumaPressable && w.semanticLabel == label,
);

LumaButton _primary(WidgetTester tester, String label) => tester
    .widgetList<LumaButton>(find.byType(LumaButton))
    .lastWhere((b) => b.label == label);

Future<void> _pickDay(
  WidgetTester tester,
  DateTime day, {
  String field = 'Choose a date',
}) async {
  await _tap(tester, field);
  final key = ValueKey('day-${dateKey(day)}');
  if (find.byKey(key).evaluate().isEmpty) {
    await tester.tap(
      find.byWidgetPredicate(
        (w) => w is LumaIconButton && w.semanticLabel == 'Previous month',
      ),
    );
    await tester.pumpAndSettle();
  }
  await tester.tap(find.byKey(key));
  await tester.pumpAndSettle();
  await _tap(tester, 'Done');
}

/// Welcome, privacy and name, up to the focus question.
Future<void> _toFocus(WidgetTester tester, {String name = ''}) async {
  await _tapAll(tester, ['Get Started', 'Accept all', 'I agree']);
  if (name.isEmpty) {
    await _tap(tester, 'Skip for now');
    return;
  }
  await tester.enterText(find.byType(TextField), name);
  await tester.testTextInput.receiveAction(TextInputAction.next);
  await tester.pump();
  expect(find.text('Nice to meet you,\n$name!'), findsOneWidget);
  await tester.pump(GreetScreen.hold);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('welcome matches the reference copy', (tester) async {
    final state = await _start(tester);
    expect(state.onboarded, isFalse);
    expect(find.text('Petaly'), findsOneWidget);
    expect(find.text('Know your body.\nLove your journey.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('both privacy agreements are needed to go on', (tester) async {
    await _start(tester);
    await _tap(tester, 'Get Started');
    expect(_primary(tester, 'I agree').onPressed, isNull);
    final en = lookupAppLocalizations(const Locale('en'));
    await _tap(tester, en.onbPrivacyData);
    expect(_primary(tester, 'I agree').onPressed, isNull);
    await _tap(tester, en.onbPrivacyEstimates);
    expect(_primary(tester, 'I agree').onPressed, isNotNull);
  });

  testWidgets('cycle path saves every answer', (tester) async {
    final state = await _start(tester);
    final start = addDays(dateOnly(DateTime.now()), -9);
    await _toFocus(tester, name: 'Sam');

    expect(find.text('What would you\nlike to focus on?'), findsOneWidget);
    await _tap(tester, 'Continue');
    await _tapAll(tester, ['Understand\nmy symptoms', 'Continue']);

    expect(_primary(tester, 'Continue').onPressed, isNull); // regularity
    await _tapAll(tester, [Patterns.regular, 'Continue']);

    expect(_primary(tester, 'Continue').onPressed, isNull); // no date yet
    await _pickDay(tester, start);
    await _tap(tester, 'Continue');

    await tester.tap(_pressable('More days'));
    await tester.pumpAndSettle();
    expect(find.text('6'), findsOneWidget);
    await _tap(tester, 'Continue');

    for (var i = 0; i < 2; i++) {
      await tester.tap(_pressable('More days'));
      await tester.pumpAndSettle();
    }
    expect(find.text('30'), findsOneWidget);
    await _tap(tester, 'Continue');

    expect(find.text('Sam, how do\nyou feel today?'), findsOneWidget);
    await _tapAll(tester, ['Cramps', 'Continue']);

    await tester.tap(find.byType(GlassSwitch));
    await tester.pumpAndSettle();
    await _tapAll(tester, ['Continue', 'Continue']);
    expect(find.text('You’re all set!'), findsOneWidget);
    await _tap(tester, 'Go to My Dashboard');

    expect(state.onboarded, isTrue);
    expect(state.displayName, 'Sam');
    expect(state.energyMode, isFalse);
    expect(state.periodStarts, [start]);
    expect(state.periodLength, 6);
    expect(state.cycleLength, 30);
    expect(state.goal, Goals.track);
    expect(state.remindersOptIn, isTrue);
    expect(state.logFor(DateTime.now())?.symptoms, {'Cramps'});
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.healthGoals, [HealthGoals.track, HealthGoals.symptoms]);
  });

  testWidgets('skipping everything starts without estimates', (tester) async {
    final state = await _start(tester);
    await _toFocus(tester);
    await _tapAll(tester, ['Skip for now', 'Skip for now']); // focus, goals
    await _tapAll(tester, [Patterns.irregular, 'Continue']);
    await _tapAll(tester, [
      "I don't remember",
      'Skip for now',
      "I'm not sure",
      'I feel good today',
      'Skip for now',
      'Skip for now',
    ]);
    await _tap(tester, 'Go to My Dashboard');
    expect(state.onboarded, isTrue);
    expect(state.displayName, '');
    expect(state.periodStarts, isEmpty);
    expect(state.energyMode, isTrue);
    expect(state.remindersOptIn, isFalse);
    expect(state.logFor(DateTime.now()), isNull);
  });

  testWidgets('pregnancy asks the due date instead of the cycle', (
    tester,
  ) async {
    final state = await _start(tester);
    final today = dateOnly(DateTime.now());
    await _toFocus(tester);
    await _tapAll(tester, ['Pregnancy\nJourney', 'Continue']);
    expect(find.text('When is your\ndue date?'), findsOneWidget);
    await _pickDay(tester, today, field: 'Choose your due date');
    await _tap(tester, 'Continue');
    expect(find.text('How do you\nfeel today?'), findsOneWidget);
    await _tapAll(tester, ['I feel good today', 'Skip for now', 'Continue']);
    await _tap(tester, 'Go to My Dashboard');
    expect(state.goal, Goals.pregnancy);
    expect(state.dueDate, today);
    expect(state.periodStarts, isEmpty);
  });

  testWidgets('pregnancy planning asks the trying questions', (tester) async {
    final state = await _start(tester);
    await _toFocus(tester);
    await _tap(tester, 'Continue');
    await _tapAll(tester, ['Pregnancy\nplanning', 'Continue']);
    await _tap(tester, 'Excited');
    expect(find.textContaining('fertile window'), findsOneWidget);
    await _tapAll(tester, [
      'Continue',
      'As soon as possible',
      'Continue',
      'Under 3 months',
      'Continue',
    ]);
    expect(find.text('Is your cycle\nregular?'), findsOneWidget);
    await _tapAll(tester, [Patterns.none, 'Continue']);
    // No periods right now: straight to how you feel.
    expect(find.text('How do you\nfeel today?'), findsOneWidget);
    await _tapAll(tester, ['I feel good today', 'Skip for now', 'Continue']);
    await _tap(tester, 'Go to My Dashboard');
    expect(state.goal, Goals.trying);
    expect(state.tryingFeeling, 'Excited');
    expect(state.tryingTiming, 'As soon as possible');
    expect(state.tryingDuration, 'Under 3 months');
    expect(state.energyMode, isTrue);
  });

  testWidgets('back skips the greeting and keeps the goals', (tester) async {
    await _start(tester);
    await _toFocus(tester, name: 'Sam');
    await tester.tap(_pressable('Back'));
    await tester.pumpAndSettle();
    expect(find.text('What should we\ncall you?'), findsOneWidget);

    await tester.tap(find.text('Continue').last); // name kept: greets again
    await tester.pump();
    expect(find.text('Nice to meet you,\nSam!'), findsOneWidget);
    await tester.pump(GreetScreen.hold);
    await tester.pumpAndSettle();
    await _tapAll(tester, ['Continue', 'Learn about\nmy health', 'Continue']);
    await tester.tap(_pressable('Back'));
    await tester.pumpAndSettle();
    final card = tester.widget<RefOptionCard>(
      find.widgetWithText(RefOptionCard, 'Learn about\nmy health'),
    );
    expect(card.selected, isTrue);
  });

  testWidgets('finishing shows the closable offer, then the app', (
    tester,
  ) async {
    await _start(tester);
    await _toFocus(tester);
    await _tapAll(tester, ['Continue', 'Continue', Patterns.regular]);
    await _tap(tester, 'Continue');
    await _pickDay(tester, dateOnly(DateTime.now()));
    await _tapAll(tester, ['Continue', 'Continue', 'Continue']);
    await _tapAll(tester, ['Continue', 'Continue', 'Continue']);
    await _tap(tester, 'Go to My Dashboard');
    // The paywall opens once over the new dashboard and closes with X.
    expect(find.byType(PremiumScreen), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Close Premium'));
    await tester.pumpAndSettle();
    expect(find.byType(PremiumScreen), findsNothing);
    expect(find.byType(LumaTabBar), findsOneWidget);
    expect(find.text('Today'), findsWidgets);
  });
}
