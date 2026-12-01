import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/greet_step.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/ready_step.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' show GlassSwitch;
import 'package:flutter_test/flutter_test.dart';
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

/// Taps the last widget showing [label] (the incoming page wins during a
/// transition) and lets everything settle.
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

Future<void> _back(WidgetTester tester) async {
  await tester.tap(
    find.byWidgetPredicate(
      (w) => w is LumaIconButton && w.semanticLabel == 'Back',
    ),
  );
  await tester.pumpAndSettle();
}

/// The ready screen builds for ~2s, then shows the summary.
Future<void> _waitForReady(WidgetTester tester) async {
  await tester.pump(ReadyStep.building);
  await tester.pumpAndSettle();
}

/// Opens the date field, picks [day] in the sheet and confirms.
Future<void> _pickDay(WidgetTester tester, DateTime day) async {
  await _tap(tester, 'Choose the first day');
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

LumaButton _primary(WidgetTester tester, String label) => tester
    .widgetList<LumaButton>(find.byType(LumaButton))
    .lastWhere((b) => b.label == label);

void main() {
  testWidgets('a new user sees the welcome screen with a sample ring', (
    tester,
  ) async {
    final state = await _start(tester);
    expect(state.onboarded, isFalse);
    expect(find.text('Know your body.\nLove your journey.'), findsOneWidget);
    expect(find.byType(PetalRing), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('privacy must be accepted before going on', (tester) async {
    await _start(tester);
    await _tap(tester, 'Get started');
    expect(find.text('Your data, your phone'), findsOneWidget);
    expect(_primary(tester, 'I agree').onPressed, isNull);

    await _tap(tester, 'I understand');
    expect(_primary(tester, 'I agree').onPressed, isNotNull);
  });

  testWidgets('regular cycle: date, lengths, first log and reminders', (
    tester,
  ) async {
    final state = await _start(tester);
    final start = addDays(dateOnly(DateTime.now()), -9);
    await _tapAll(tester, ['Get started', 'I understand', 'I agree']);
    await tester.enterText(find.byType(TextField), 'Sara');
    // The keyboard's "next" key moves on, like a real user would.
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    // "Nice to meet you, Sara" moves on by itself.
    expect(find.text('Nice to meet you,\nSara'), findsOneWidget);
    await tester.pump(GreetStep.hold);
    await tester.pumpAndSettle();
    await _tapAll(tester, [
      'Track my cycle',
      'Continue',
      'Regular',
      'Continue',
    ]);

    expect(_primary(tester, 'Continue').onPressed, isNull); // no date yet
    await _pickDay(tester, start);
    expect(_primary(tester, 'Continue').onPressed, isNotNull);
    await _tapAll(tester, ['Continue', 'Continue', 'Continue']); // 5 / 28
    expect(find.text('Sara, how do you feel today?'), findsOneWidget);
    await _tapAll(tester, ['Cramps', 'Fatigue', 'Continue']);

    expect(find.text('Would you like reminders?'), findsOneWidget);
    await tester.tap(find.byType(GlassSwitch));
    await tester.pumpAndSettle();
    await _tap(tester, 'Continue');

    await _waitForReady(tester);
    expect(find.text("You're all set!"), findsOneWidget);
    expect(find.text('Welcome to LUMA, Sara'), findsOneWidget);
    expect(find.text('Next period (estimate)'), findsOneWidget);
    expect(
      find.text('Estimates only. Not a method of contraception.'),
      findsOneWidget,
    );
    await _tap(tester, 'Go to my dashboard');

    expect(state.onboarded, isTrue);
    expect(state.energyMode, isFalse);
    expect(state.periodStarts, [start]);
    expect(state.engine.nextPeriod, addDays(start, 28));
    expect(state.logFor(DateTime.now())!.symptoms, {'Cramps', 'Fatigue'});

    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.displayName, 'Sara');
    expect(restored.goal, 'Track my cycle');
    expect(restored.cycleLength, 28);
    expect(restored.periodLength, 5);
    expect(restored.remindersOptIn, isTrue);
  });

  testWidgets('irregular cycle with no date starts without estimates', (
    tester,
  ) async {
    final state = await _start(tester);
    await _tapAll(tester, [
      'Get started',
      'I understand',
      'I agree',
      'Skip',
      'Understand my body',
      'Continue',
      'Irregular',
      'Continue',
      "I don't remember",
      'Continue', // period length
      "I'm not sure", // cycle length
      'I feel good today',
      'Continue', // reminders
    ]);
    await _waitForReady(tester);
    expect(find.text("Let's learn your rhythm"), findsOneWidget);
    await _tap(tester, 'Go to my dashboard');

    expect(state.onboarded, isTrue);
    expect(state.goal, 'Understand my energy');
    expect(state.periodStarts, isEmpty);
    expect(state.energyMode, isTrue);
    expect(state.remindersOptIn, isFalse);
    expect(state.logFor(DateTime.now()), isNull);
  });

  testWidgets('trying to conceive asks three optional questions', (
    tester,
  ) async {
    await _start(tester);
    await _tapAll(tester, [
      'Get started',
      'I understand',
      'I agree',
      'Skip',
      'Trying to conceive',
      'Continue',
      'Excited',
      'Continue',
      'No rush, just learning',
      'Continue',
      '3 to 6 months',
      'Continue',
    ]);
    expect(find.text('Is your cycle regular?'), findsOneWidget);

    // Back keeps the answer.
    await _back(tester);
    final tile = tester.widget<LumaChoiceTile>(
      find.widgetWithText(LumaChoiceTile, '3 to 6 months'),
    );
    expect(tile.selected, isTrue);

    await _tapAll(tester, [
      'Continue',
      'No periods right now',
      'Continue',
      'Skip', // feel
      'Continue', // reminders
    ]);
    await _waitForReady(tester);
    await _tap(tester, 'Go to my dashboard');

    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.goal, 'Trying to conceive');
    expect(restored.tryingFeeling, 'Excited');
    expect(restored.tryingTiming, 'No rush, just learning');
    expect(restored.tryingDuration, '3 to 6 months');
    expect(restored.periodStarts, isEmpty);
  });

  testWidgets('pregnancy can skip the due date', (tester) async {
    final state = await _start(tester);
    await _tapAll(tester, [
      'Get started',
      'I understand',
      'I agree',
      'Skip',
      'Follow my pregnancy',
      'Continue',
    ]);
    expect(find.text('When is your due date?'), findsOneWidget);
    await _tapAll(tester, ['Skip', 'Skip', 'Continue']);
    await _waitForReady(tester);
    expect(find.text("Let's take care of you and your baby."), findsOneWidget);
    await _tap(tester, 'Go to my dashboard');

    expect(state.goal, 'Follow my pregnancy');
    expect(state.dueDate, isNull);
    expect(state.periodStarts, isEmpty);
  });

  testWidgets('back keeps the chosen goal', (tester) async {
    await _start(tester);
    await _tapAll(tester, [
      'Get started',
      'I understand',
      'I agree',
      'Skip',
      'Track my cycle',
      'Continue',
    ]);
    await _back(tester);
    final card = tester.widget<LumaChoiceCard>(
      find.widgetWithText(LumaChoiceCard, 'Track my cycle'),
    );
    expect(card.selected, isTrue);
  });

  testWidgets('finishing lands on the app with the glass tab bar', (
    tester,
  ) async {
    await _start(tester);
    await _tapAll(tester, [
      'Get started',
      'I understand',
      'I agree',
      'Skip',
      'Track my cycle',
      'Continue',
      'Regular',
      'Continue',
    ]);
    await _pickDay(tester, dateOnly(DateTime.now()));
    await _tapAll(tester, ['Continue', 'Continue', 'Continue', 'Skip']);
    await _tap(tester, 'Continue'); // reminders
    await _waitForReady(tester);
    await _tap(tester, 'Go to my dashboard');
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Today'), findsWidgets);
  });
}
