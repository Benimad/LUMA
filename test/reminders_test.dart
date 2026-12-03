import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/features/settings/presentation/reminders_screen.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' show GlassHost, GlassSwitch;
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> _state([Map<String, Object> extra = const {}]) async {
  SharedPreferences.setMockInitialValues({
    'onboarded': true,
    'starts': [dateKey(addDays(dateOnly(DateTime.now()), -10))],
    ...extra,
  });
  return AppState.load(await PreferencesAppRepository.create());
}

Future<NoopReminderScheduler> _open(
  WidgetTester tester,
  AppState state, {
  bool allow = true,
}) async {
  tester.view.physicalSize = const Size(430, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final scheduler = NoopReminderScheduler(allow: allow);
  ReminderScheduler.instance = scheduler;
  addTearDown(() => ReminderScheduler.instance = NoopReminderScheduler());
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => GlassHost(child: child!),
      home: RemindersScreen(state: state),
    ),
  );
  await tester.pumpAndSettle();
  return scheduler;
}

Finder _switch(String title) => find.descendant(
  of: find.ancestor(of: find.text(title), matching: find.byType(Row)).first,
  matching: find.byType(GlassSwitch),
);

void main() {
  testWidgets('turning one on asks the phone first, then saves', (
    tester,
  ) async {
    final state = await _state();
    final scheduler = await _open(tester, state);
    expect(scheduler.permissionRequests, 0); // nothing asked on open
    await tester.tap(_switch('Period coming soon'));
    await tester.pumpAndSettle();
    expect(scheduler.permissionRequests, 1);
    expect(state.reminders.periodSoon, isTrue);
    expect(find.text('Days before'), findsOneWidget); // stepper slides in
    await tester.tap(find.bySemanticsLabel('One day more'));
    await tester.pumpAndSettle();
    expect(state.reminders.periodSoonDays, 3);
    final restored = await AppState.load(
      await PreferencesAppRepository.create(),
    );
    expect(restored.reminders.periodSoonDays, 3);
  });

  testWidgets('if the phone says no, nothing turns on and we explain', (
    tester,
  ) async {
    final state = await _state();
    await _open(tester, state, allow: false);
    await tester.tap(_switch('Daily check-in'));
    await tester.pumpAndSettle();
    expect(state.reminders.dailyLog, isFalse);
    expect(
      find.textContaining('Notifications are off for Petaly'),
      findsOneWidget,
    );
  });

  testWidgets('the lock screen preview follows "Discreet text"', (
    tester,
  ) async {
    final state = await _state();
    await _open(tester, state);
    expect(find.text('A gentle reminder from Petaly.'), findsOneWidget);
    await tester.tap(_switch('Discreet text'));
    await tester.pumpAndSettle();
    expect(state.reminders.discreet, isFalse);
    expect(find.text('Your period may start soon'), findsOneWidget);
  });

  testWidgets('pregnancy pauses the cycle reminders', (tester) async {
    final state = await _state({'goal': 'Follow my pregnancy'});
    await _open(tester, state);
    expect(find.textContaining('paused while you follow'), findsOneWidget);
    expect(find.text('Period coming soon'), findsNothing);
    expect(find.text('Pill reminder'), findsOneWidget);
  });

  test('sync schedules the plan and follows a new period start', () async {
    final state = await _state({});
    await state.setReminders(const ReminderSettings(periodStart: true));
    final scheduler = NoopReminderScheduler();
    final sync = ReminderSync(state, scheduler);
    await sync.sync();
    final first = scheduler.applied.single;
    expect(first.id, ReminderIds.periodStart);
    // Logging a new start moves the reminder to the next cycle.
    await state.addPeriodStart(dateOnly(DateTime.now()));
    await sync.sync();
    expect(scheduler.applied.single.at!.isAfter(first.at!), isTrue);
    sync.dispose();
  });

  test('onboarding opt-in turns on the two cycle reminders', () async {
    final state = await _state({'onboarded': false});
    await state.completeOnboarding(
      lastPeriod: dateOnly(DateTime.now()),
      remindersOptIn: true,
      cycle: 28,
      period: 5,
    );
    expect(state.reminders.periodSoon, isTrue);
    expect(state.reminders.periodStart, isTrue);
    expect(state.reminders.dailyLog, isFalse);
  });
}
