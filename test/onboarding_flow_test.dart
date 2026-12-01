import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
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

Future<void> _pickDay(WidgetTester tester, DateTime day) async {
  await _tap(tester, 'Choose a date');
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
  testWidgets('welcome matches the reference copy', (tester) async {
    final state = await _start(tester);
    expect(state.onboarded, isFalse);
    expect(find.text('LUMA'), findsOneWidget);
    expect(find.text('Know your body.\nLove your journey.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('full flow saves date, length, goals, reminders and focus', (
    tester,
  ) async {
    final state = await _start(tester);
    final start = addDays(dateOnly(DateTime.now()), -9);
    await _tap(tester, 'Get Started');

    expect(find.text('1 / 8'), findsOneWidget);
    expect(_primary(tester, 'Continue').onPressed, isNull); // no date yet
    await _pickDay(tester, start);
    await _tap(tester, 'Continue');

    expect(find.text('2 / 8'), findsOneWidget);
    await tester.tap(_pressable('More days'));
    await tester.pumpAndSettle();
    await tester.tap(_pressable('More days'));
    await tester.pumpAndSettle();
    expect(find.text('30'), findsOneWidget);
    await _tap(tester, 'Continue');

    expect(find.text('What are your\nhealth goals?'), findsOneWidget);
    await _tapAll(tester, ['Understand\nmy symptoms', 'Continue']);

    expect(find.text('Would you like\ngentle reminders?'), findsOneWidget);
    await tester.tap(find.byType(GlassSwitch));
    await tester.pumpAndSettle();
    await _tapAll(tester, ['Continue', 'Continue']); // focus: default
    expect(
      find.text('Your health questions,\nanswered with care.'),
      findsOneWidget,
    );
    await _tap(tester, 'Continue');

    expect(find.text('You’re all set!'), findsOneWidget);
    await _tap(tester, 'Go to My Dashboard');

    expect(state.onboarded, isTrue);
    expect(state.energyMode, isFalse);
    expect(state.periodStarts, [start]);
    expect(state.cycleLength, 30);
    expect(state.goal, Goals.track);
    expect(state.remindersOptIn, isTrue);
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.healthGoals, [HealthGoals.track, HealthGoals.symptoms]);
    expect(restored.remindersOptIn, isTrue);
  });

  testWidgets('skipping every step starts without estimates', (tester) async {
    final state = await _start(tester);
    await _tap(tester, 'Get Started');
    for (var i = 0; i < 6; i++) {
      await _tap(tester, 'Skip for now');
    }
    await _tap(tester, 'Go to My Dashboard');
    expect(state.onboarded, isTrue);
    expect(state.periodStarts, isEmpty);
    expect(state.energyMode, isTrue);
    expect(state.remindersOptIn, isFalse);
  });

  testWidgets('pregnancy journey focus switches the app mode', (tester) async {
    final state = await _start(tester);
    await _tap(tester, 'Get Started');
    for (var i = 0; i < 4; i++) {
      await _tap(tester, 'Skip for now');
    }
    await _tapAll(tester, ['Pregnancy\nJourney', 'Continue', 'Continue']);
    await _tap(tester, 'Go to My Dashboard');
    expect(state.goal, Goals.pregnancy);
    expect(state.periodStarts, isEmpty);
  });

  testWidgets('pregnancy planning goal means trying to conceive', (
    tester,
  ) async {
    final state = await _start(tester);
    await _tapAll(tester, ['Get Started', 'Skip for now', 'Skip for now']);
    await _tapAll(tester, ['Pregnancy\nplanning', 'Continue']);
    for (var i = 0; i < 3; i++) {
      await _tap(tester, 'Skip for now');
    }
    await _tap(tester, 'Go to My Dashboard');
    expect(state.goal, Goals.trying);
  });

  testWidgets('back keeps the chosen goals', (tester) async {
    await _start(tester);
    await _tapAll(tester, ['Get Started', 'Skip for now', 'Skip for now']);
    await _tapAll(tester, ['Learn about\nmy health', 'Continue']);
    await tester.tap(_pressable('Back'));
    await tester.pumpAndSettle();
    final card = tester.widget<RefOptionCard>(
      find.widgetWithText(RefOptionCard, 'Learn about\nmy health'),
    );
    expect(card.selected, isTrue);
  });

  testWidgets('finishing lands on the app with the glass tab bar', (
    tester,
  ) async {
    await _start(tester);
    await _tap(tester, 'Get Started');
    await _pickDay(tester, dateOnly(DateTime.now()));
    await _tap(tester, 'Continue');
    for (var i = 0; i < 5; i++) {
      await _tap(tester, 'Skip for now');
    }
    await _tap(tester, 'Go to My Dashboard');
    expect(find.byType(LumaTabBar), findsOneWidget);
    expect(find.text('Today'), findsWidgets);
  });
}
