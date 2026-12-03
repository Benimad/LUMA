import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/ask_context.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_screens.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

Future<AppState> pumpPregnant(WidgetTester tester, {DateTime? due}) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'goal': 'Follow my pregnancy',
    if (due != null) 'dueDate': dateKey(due),
  });
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return state;
}

void main() {
  group('progress', () {
    test('weeks and days come from the due date', () {
      // 12 weeks and 3 days: 87 days pregnant, 193 days to go.
      final due = addDays(today, 193);
      final p = PregnancyProgress.fromDue(due, today);
      expect((p.week, p.dayOfWeek), (12, 3));
      expect(p.trimester, 1);
      expect(p.daysLeft(today), 193);
      expect(PregnancyProgress.fromDue(addDays(today, 70), today).trimester, 3);
    });

    test('a chosen week gives the matching due date', () {
      final due = dueFromWeek(20, today);
      expect(PregnancyProgress.fromDue(due, today).week, 20);
      expect(PregnancyProgress.fromDue(due, today).dayOfWeek, 0);
    });

    test('sizes and stages cover every week', () {
      for (var w = 0; w <= 45; w++) {
        expect(babySize(w).emoji, isNotEmpty);
        expect(pregnancyStage(w), inInclusiveRange(0, 10));
      }
      expect(babySize(12).fruit, 'kiwi');
    });

    test('the AI context gets the week, not cycle estimates', () {
      final ctx = buildAskContext(
        engine: CycleEngine(starts: const [], cycleLength: 28, periodLength: 5),
        logs: const {},
        goal: 'Follow my pregnancy',
        energyMode: false,
        today: today,
        dueDate: addDays(today, 193),
      );
      expect(ctx, {'goal': 'Follow my pregnancy', 'pregnancyWeek': 12});
    });
  });

  testWidgets('Today shows the week, the fruit and the countdown', (
    tester,
  ) async {
    await pumpPregnant(tester, due: addDays(today, 193));
    expect(find.text('Week 12, day 3'), findsOneWidget);
    expect(find.text('First trimester'), findsOneWidget);
    expect(find.text('About the size of a kiwi'), findsOneWidget);
    expect(find.text('193 days to go'), findsOneWidget);

    await tester.tap(find.text('See this week'));
    await tester.pumpAndSettle();
    expect(find.text('Week 12'), findsOneWidget);
    expect(find.text('Your baby'), findsOneWidget);
    final page = find
        .descendant(
          of: find.byType(PregnancyWeekScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('When to call for help'),
      200,
      scrollable: page,
    );
    expect(find.text('When to call for help'), findsOneWidget);
    await tester.drag(page, const Offset(0, 2000));
    await tester.pumpAndSettle();

    // Browse to week 20 in the horizontal week strip.
    final strip = find.descendant(
      of: find.byType(PregnancyWeekScreen),
      matching: find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.right,
      ),
    );
    final w20 = find.descendant(of: strip, matching: find.text('20'));
    await tester.scrollUntilVisible(w20, 120, scrollable: strip);
    await tester.tap(w20);
    await tester.pumpAndSettle();
    expect(find.text('About the size of a banana'), findsOneWidget);
  });

  testWidgets('no due date: the wheel sets the week', (tester) async {
    final state = await pumpPregnant(tester);
    expect(find.text('Follow your pregnancy week by week'), findsOneWidget);
    await tester.tap(find.text('Add week or due date'));
    await tester.pumpAndSettle();
    expect(find.text('Select your pregnancy week'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(PregnancyProgress.fromDue(state.dueDate!, today).week, 6);
    expect(find.text('Week 6'), findsOneWidget);
    expect(find.byType(PregnancyDisc), findsOneWidget);
  });
}
