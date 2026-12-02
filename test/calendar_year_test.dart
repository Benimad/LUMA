import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/calendar/presentation/calendar_screen.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:cycle_app/features/day_log/presentation/log_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  testWidgets('select a past month and edit the chosen day', (tester) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final year = DateTime.now().year - 1;
    final target = DateTime(year, 3, 16);
    SharedPreferences.setMockInitialValues({
      'starts': [dateKey(DateTime(year, 3, 10))],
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
    await tester.tap(find.text('Year'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Previous year'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mar'));
    await tester.pumpAndSettle();
    expect(find.text('March $year'), findsOneWidget);
    await tester.tap(
      find
          .descendant(
            of: find.byType(TableCalendar<dynamic>),
            matching: find.text('16'),
          )
          .hitTestable(),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Cycle day 7'), findsOneWidget);
    // "Edit period" above the grid pushes this button below a 1000 px
    // window: centre it before tapping.
    await Scrollable.ensureVisible(
      tester.element(find.text('Log this day')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log this day'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(LogChip, 'Calm'));
    await tester.ensureVisible(find.text('Save day'));
    await tester.tap(find.text('Save day'));
    await tester.pumpAndSettle();
    expect(state.logFor(target)?.mood, 'calm');
    expect(find.text('Edit this day'), findsOneWidget);
  });
}
