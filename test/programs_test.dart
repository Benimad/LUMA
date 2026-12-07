import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/programs/presentation/programs.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phosphor_icons/phosphor_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

Future<AppState> load() async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'starts': [dateKey(addDays(today, -5))],
  });
  return AppState.load(await PreferencesAppRepository.create());
}

void main() {
  test('one step per day, a missed day never resets, saved', () async {
    final s = await load();
    await s.startProgram('sleep');
    expect(s.programDayNumber, 1);
    await s.markProgramDone(today);
    await s.markProgramDone(today); // twice the same day counts once
    expect(s.programDone, hasLength(1));
    // Skip a day: the next step is day 2, not day 3.
    await s.markProgramDone(addDays(today, 2));
    expect(s.programDayNumber, 3);
    for (var i = 3; i < 10; i++) {
      await s.markProgramDone(addDays(today, i));
    }
    expect(s.programComplete, isTrue);
    expect(s.programDone, hasLength(7));
    final again = await AppState.load(await PreferencesAppRepository.create());
    expect((again.programId, again.programComplete), ('sleep', true));
    await again.stopProgram();
    expect(again.programActive, isFalse);
  });

  testWidgets('start from Advice, follow on Today, mark done', (tester) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final s = await load();
    await tester.pumpWidget(CycleApp(state: s));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(PhosphorIconsRegular.bookOpenText));
    await tester.pumpAndSettle();
    expect(find.text('7-day programs'), findsOneWidget);
    await tester.tap(find.text('Ease PMS naturally'));
    await tester.pumpAndSettle();
    final start = find.text('Start the program');
    await tester.scrollUntilVisible(
      start,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ProgramScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(s.programId, 'pms');
    await tester.ensureVisible(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(PhosphorIconsRegular.calendarCheck));
    await tester.pumpAndSettle();
    final card = find.byType(ProgramTodayCard);
    await tester.scrollUntilVisible(
      card,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(tester.element(card), alignment: 0.3);
    await tester.pumpAndSettle();
    expect(find.text('Notice your signs'), findsOneWidget);
    await tester.tap(find.text('Mark today as done'));
    await tester.pumpAndSettle();
    expect(s.programDone, [dateKey(today)]);
    expect(find.text('Done for today. See you tomorrow!'), findsWidgets);
    await tester.pump(const Duration(seconds: 7)); // toast leaves
    await tester.pumpAndSettle();
  });
}
