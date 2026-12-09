import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/core/design_system/design_system.dart'
    show LumaTabBar;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/advice/presentation/advice_screen.dart';
import 'package:cycle_app/features/calendar/presentation/calendar_screen.dart';
import 'package:cycle_app/features/insights/presentation/insights_screen.dart';
import 'package:cycle_app/features/messages/presentation/messages_screen.dart';
import 'package:cycle_app/features/today/presentation/home_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

/// Pumps the app in [code] with a period that started yesterday.
Future<AppLocalizations> pumpIn(WidgetTester tester, String code) async {
  tester.view.physicalSize = const Size(430, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'locale': code,
    'starts': [dateKey(addDays(dateOnly(DateTime.now()), -1))],
  });
  final state = await AppState.load(await PreferencesAppRepository.create());
  await tester.pumpWidget(CycleApp(state: state));
  await tester.pumpAndSettle();
  return lookupAppLocalizations(Locale(code));
}

Finder tab(String label) =>
    find.descendant(of: find.byType(LumaTabBar), matching: find.text(label));

void main() {
  testWidgets('French: Today and Calendar are translated', (tester) async {
    final l = await pumpIn(tester, 'fr');

    expect(find.text('Jour 2 des règles'), findsOneWidget);
    expect(find.text(l.todayLogFeels), findsOneWidget);
    expect(find.text('Aujourd’hui'), findsWidgets); // tab label
    expect(find.text('Period day 2'), findsNothing);

    await tester.tap(tab('Calendrier'));
    await tester.pumpAndSettle();
    expect(find.byType(TableCalendar<dynamic>), findsOneWidget);
    expect(find.text('Modifier les règles'), findsOneWidget);
    expect(find.text('Prévues'), findsOneWidget);
    // Header eyebrow and the day panel title.
    expect(find.textContaining('Jour 2 du cycle'), findsWidgets);
    expect(find.text('Mois'), findsOneWidget);
    expect(find.text('Année'), findsOneWidget);
  });

  testWidgets('Arabic: right-to-left, translated, tabs open their screen', (
    tester,
  ) async {
    final l = await pumpIn(tester, 'ar');

    final status = find.text(l.todayStatusPeriodDay(2));
    expect(status, findsOneWidget);
    expect(Directionality.of(tester.element(status)), TextDirection.rtl);
    // The first tab (Today) sits on the right in RTL.
    expect(
      tester.getCenter(tab(l.shellToday)).dx,
      greaterThan(tester.getCenter(tab(l.shellMessages)).dx),
    );

    // Each label opens its own screen (the glass bar hit-tests by position).
    final tabs = <String, Type>{
      l.shellCalendar: CalendarScreen,
      l.shellInsights: InsightsScreen,
      l.shellAdvice: AdviceScreen,
      l.shellMessages: MessagesScreen,
      l.shellToday: HomeScreen,
    };
    for (final MapEntry(key: label, value: screen) in tabs.entries) {
      await tester.tap(tab(label));
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget, reason: label);
    }

    await tester.tap(tab(l.shellCalendar));
    await tester.pumpAndSettle();
    expect(find.text(l.cvPredicted), findsOneWidget);
    expect(find.textContaining(l.calCycleDay(2)), findsWidgets);
  });
}
