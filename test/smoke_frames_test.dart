// Walks the main screens and taps the usual things, checking for errors on
// every animation frame, not only after pumpAndSettle (a mid-animation
// assertion showed the red screen on the simulator: LESSONS.md).

import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/fake_billing_service.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/messages/presentation/thread_screen.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';
import 'support/ix_finder.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';

final today = dateOnly(DateTime.now());

Map<String, Object> richData() {
  final starts = [-89, -61, -33, -5].map((d) => addDays(today, d)).toList();
  final logs = <String, dynamic>{};
  for (final s in starts) {
    for (var i = 0; i < 4; i++) {
      logs[dateKey(addDays(s, i))] = DayLog(
        flow: i < 2 ? 3 : 1,
        symptoms: {'Cramps'},
        moods: {'calm'},
      ).toJson();
    }
    final late = addDays(s, 24);
    if (!late.isAfter(today)) {
      logs[dateKey(late)] = DayLog(
        symptoms: {'Fatigue'},
        weightKg: 60,
        temperatureC: 36.6,
      ).toJson();
    }
  }
  return {
    'onboarded': true,
    'displayName': 'Sara',
    'aiConsent': true,
    'starts': starts.map(dateKey).toList(),
    'logs': jsonEncode(logs),
  };
}

void main() {
  testWidgets('no error on any frame across the main flows', (tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(richData());
    // Premium, so the flow walks the full history and the doctor report.
    final state = await AppState.load(
      await PreferencesAppRepository.create(),
      billing: FakeBillingService(current: const BillingStatus(active: true)),
    );
    await state.refreshBilling();
    await tester.pumpWidget(CycleApp(state: state));

    /// Pumps ~0.6 s frame by frame and fails on the first error.
    Future<void> frames(String step) async {
      for (var i = 0; i < 36; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(tester.takeException(), isNull, reason: step);
      }
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: step);
    }

    Future<void> tapIt(Finder f, String step) async {
      expect(f, findsWidgets, reason: 'missing: $step');
      await tester.tap(f.hitTestable().first, warnIfMissed: false);
      await frames(step);
    }

    Future<void> back() async {
      final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
      nav.maybePop();
      await frames('back');
    }

    // The tab bar is drawn last, so its icon is the last match.
    Future<void> tab(Ix icon, String name) =>
        tapIt(findIx(icon).last, 'tab $name');

    await frames('launch');

    // The bell: notifications centre and back.
    await tapIt(findIx(Ix.notification), 'bell');
    await back();

    // Today: week days one after another, a story, the Ask bubble.
    for (final n in ['${addDays(today, -1).day}', '${today.day}']) {
      final day = find.text(n);
      if (day.evaluate().isEmpty) continue;
      await tapIt(day, 'week day $n');
      await back();
    }
    final story = find.text('Symptoms to expect');
    // The row sits below the fold, and the phase stories come after
    // the recap and the three body cards.
    final row = find.byKey(const ValueKey('daily-insights-row'));
    await tester.scrollUntilVisible(
      row,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.scrollUntilVisible(
      story,
      200,
      scrollable: find
          .descendant(of: row, matching: find.byType(Scrollable))
          .first,
    );
    await Scrollable.ensureVisible(tester.element(story), alignment: 0.5);
    await frames('scroll to stories');
    await tapIt(story, 'open story');
    for (var i = 0; i < 3; i++) {
      await tester.tapAt(const Offset(330, 450));
      await frames('story next $i');
    }
    await tapIt(find.text('Ask Petaly why'), 'ask');
    await back();

    // Calendar: tap several days in a row (the red-screen case).
    await tab(Ix.calendar, 'calendar');
    for (final n in ['3', '5', '8', '5']) {
      await tapIt(
        find.descendant(
          of: find.byType(TableCalendar<dynamic>),
          matching: find.text(n),
        ),
        'calendar day $n',
      );
    }
    await tapIt(find.text('Year'), 'year view');
    await tapIt(find.text('Month'), 'month view');

    // Insights: every ⓘ, the history filter, the report.
    await tab(Ix.trendUp, 'insights');
    for (var i = 0; i < 3; i++) {
      await tapIt(findIx(Ix.info).at(i), 'info $i');
      await tapIt(find.text('Got it'), 'close info $i');
    }
    final all = find.text('All');
    await tester.scrollUntilVisible(
      all,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(tester.element(all), alignment: 0.5);
    await frames('scroll to history');
    await tapIt(all, 'history all');
    final report = find.text('Report for a doctor');
    await tester.scrollUntilVisible(
      report,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(tester.element(report), alignment: 0.5);
    await frames('scroll insights');
    await tapIt(report, 'report');
    await back();

    // Advice and Messages.
    await tab(Ix.book, 'advice');
    await tab(Ix.message, 'messages');
    await tapIt(find.text('Ask Petaly'), 'open ask');
    await back();

    // A Petaly conversation: bubbles arrive on a timer, every frame checked.
    await tapIt(find.byType(ThreadRow), 'open thread');
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull, reason: 'thread beat $i');
    }
    await back();
  });
}
