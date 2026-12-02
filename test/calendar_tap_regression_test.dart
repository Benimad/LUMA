// Regression (2026-12-02, seen on the simulator): tapping a second day in
// the calendar showed Flutter's red error screen. The selected cell's
// shadow animated with easeOutBack, the curve went past 1 and the shadow
// blur became negative. pumpAndSettle hides this, so every frame is
// checked here.

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/calendar/presentation/calendar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  testWidgets('tapping day after day never throws mid-animation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final today = dateOnly(DateTime.now());
    SharedPreferences.setMockInitialValues({
      'starts': [dateKey(addDays(today, -20))],
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(
      MaterialApp(
        theme: buildAppTheme(),
        builder: (context, child) => GlassHost(child: child!),
        home: Scaffold(
          body: ListenableBuilder(
            listenable: state,
            builder: (_, _) => CalendarScreen(state: state),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    Finder day(String n) => find
        .descendant(
          of: find.byType(TableCalendar<dynamic>),
          matching: find.text(n),
        )
        .hitTestable()
        .first;

    for (final n in ['10', '12', '14', '12']) {
      await tester.tap(day(n));
      // Every frame of the 220 ms animation, not just the end.
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(tester.takeException(), isNull, reason: 'after tapping $n');
      }
      await tester.pumpAndSettle();
    }
  });
}
