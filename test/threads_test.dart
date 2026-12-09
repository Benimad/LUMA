import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/luma_threads.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/ix_finder.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';

final today = dateOnly(DateTime.now());

CycleEngine engine(int daysAgo) => CycleEngine(
  starts: [addDays(today, -daysAgo)],
  cycleLength: 28,
  periodLength: 5,
);

void main() {
  group('threads', () {
    test('a phase thread dated when the phase began, plus check-ins', () {
      final threads = lumaThreads(
        engine: engine(20),
        logs: {
          dateKey(today): DayLog(symptoms: {'Bloating', 'Everything is fine'}),
          dateKey(addDays(today, -1)): DayLog(symptoms: {'Bloating', 'Acne'}),
        },
        goal: 'Track my cycle',
        energyMode: false,
        today: today,
      );
      final phase = threads.firstWhere((t) => t.kind == ThreadKind.phase);
      expect(phase.phase, Phase.luteal);
      expect(phase.date.isBefore(today), isTrue);
      final symptoms = threads
          .where((t) => t.kind == ThreadKind.symptom)
          .map((t) => t.symptom);
      expect(symptoms, ['Bloating', 'Acne']); // one per symptom, newest first
    });

    test('pregnancy gets the week thread, TTC the test-now thread', () {
      final preg = lumaThreads(
        engine: engine(5),
        logs: const {},
        goal: 'Follow my pregnancy',
        energyMode: false,
        today: today,
        dueDate: addDays(today, 140),
      );
      expect(preg.single.kind, ThreadKind.pregnancyWeek);
      expect(preg.single.week, 20);
      final ttc = lumaThreads(
        engine: engine(30),
        logs: const {},
        goal: 'Trying to conceive',
        energyMode: false,
        today: today,
      );
      expect(ttc.map((t) => t.kind), contains(ThreadKind.ttcTest));
    });
  });

  testWidgets('a symptom check-in answers the chosen strength', (tester) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'aiConsent': true,
      'starts': [dateKey(addDays(today, -5))],
      'logs': jsonEncode({
        dateKey(today): DayLog(symptoms: {'Cramps'}).toJson(),
      }),
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();
    await tester.tap(findIx(Ix.message).last);
    await tester.pumpAndSettle();

    expect(find.text('From Petaly'.toUpperCase()), findsOneWidget);
    final row = find.text('Cramps: a quick check-in');
    await tester.scrollUntilVisible(
      row,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(row);
    await tester.pumpAndSettle();
    // Bubbles arrive one by one (typing beat).
    Future<void> beats() async {
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 800));
      }
      await tester.pumpAndSettle();
    }

    await beats();
    expect(state.isThreadRead('sym-Cramps-${dateKey(today)}'), isTrue);
    expect(
      find.text('Hi! You logged Cramps. Let’s look at it together.'),
      findsOneWidget,
    );
    expect(find.text('How strong is it today?'), findsOneWidget);

    await tester.tap(find.text('Very strong'));
    await beats();
    expect(find.textContaining('please contact a doctor'), findsOneWidget);
    expect(find.text('Ask Petaly more'), findsOneWidget);

    await tester.tap(find.text('Thanks'));
    await tester.pumpAndSettle();
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.isThreadRead('sym-Cramps-${dateKey(today)}'), isTrue);
  });
}
