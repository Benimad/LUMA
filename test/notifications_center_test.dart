import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/notice_feed.dart';
import 'package:cycle_app/features/notifications/presentation/notifications_screen.dart';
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

List<NoticeKind> kinds(int daysAgo, {ReminderSettings? r, int hour = 22}) =>
    noticesFor(
      engine: engine(daysAgo),
      logs: const {},
      reminders: r ?? const ReminderSettings(),
      goal: 'Track my cycle',
      now: today.add(Duration(hours: hour)),
    ).map((n) => n.kind).toList();

void main() {
  group('notices', () {
    test('period soon, period start and the fertile window', () {
      expect(kinds(26), [NoticeKind.periodSoon]); // due in 2 days
      expect(kinds(29), [NoticeKind.periodStart]); // 1 day late
      expect(kinds(9), [NoticeKind.fertile]); // window opens today
      expect(kinds(15), isEmpty);
    });

    test('check-in and pill only once their time has passed', () {
      const r = ReminderSettings(dailyLog: true, pill: true);
      expect(kinds(15, r: r, hour: 8), isEmpty);
      expect(kinds(15, r: r, hour: 22), [NoticeKind.checkIn, NoticeKind.pill]);
    });

    test('pregnancy has no cycle notices', () {
      expect(
        noticesFor(
          engine: engine(26),
          logs: const {},
          reminders: const ReminderSettings(),
          goal: 'Follow my pregnancy',
          now: today,
        ),
        isEmpty,
      );
    });
  });

  testWidgets('the bell shows new items, the centre opens and clears them', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'starts': [dateKey(addDays(today, -26))],
      'logs': jsonEncode({
        dateKey(today): DayLog(symptoms: {'Headache'}).toJson(),
      }),
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();

    // Period soon + luteal phase + headache check-in.
    expect(unreadNotifications(state, DateTime.now()), 3);
    expect(find.byTooltip('Notifications, 3 new'), findsOneWidget);

    await tester.tap(findIx(Ix.notification));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('NEW'), findsOneWidget);
    expect(find.text('Your period may start soon'), findsOneWidget);
    expect(find.text('Headache: a quick check-in'), findsOneWidget);
    expect(find.text('COMING UP'), findsOneWidget);
    // Notices are read once seen; conversations stay until opened.
    expect(unreadNotifications(state, DateTime.now()), 2);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byTooltip('Notifications, 2 new'), findsOneWidget);
  });
}
