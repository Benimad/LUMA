import 'dart:convert';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/check_in.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/heads_up.dart';
import 'package:cycle_app/domain/services/notice_feed.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final today = dateOnly(DateTime.now());

/// Three 28-day cycles; cramps on day 1 of the two finished ones, so the
/// next day 1 (the estimated period start) gets a heads-up.
({CycleEngine engine, Map<String, DayLog> logs}) crampsEveryPeriod() {
  final starts = [-61, -33, -5].map((d) => addDays(today, d)).toList();
  return (
    engine: CycleEngine(starts: starts, cycleLength: 28, periodLength: 5),
    logs: {
      for (final s in starts.take(2)) dateKey(s): DayLog(symptoms: {'Cramps'}),
      dateKey(addDays(starts[2], 0)): DayLog(symptoms: {'Cramps'}),
    },
  );
}

void main() {
  test('a symptom that comes back with the period gets a heads-up', () {
    final d = crampsEveryPeriod();
    final h = headsUps(engine: d.engine, logs: d.logs, today: today);
    expect(h.first.symptom, 'Cramps');
    expect(h.first.date, d.engine.nextWindow!.likely);
  });

  test('the planner schedules one heads-up, discreet by default', () {
    final d = crampsEveryPeriod();
    final h = headsUps(engine: d.engine, logs: d.logs, today: today);
    List<PlannedReminder> plan(ReminderSettings s) => planReminders(
      settings: s,
      engine: d.engine,
      goal: 'Track my cycle',
      energyMode: false,
      now: today,
      headsUps: h,
    );
    expect(plan(const ReminderSettings()), isEmpty); // off by default
    final quiet = plan(const ReminderSettings(patterns: true)).single;
    expect(quiet.id, ReminderIds.pattern);
    expect(quiet.title, 'Petaly');
    final open = plan(
      const ReminderSettings(patterns: true, discreet: false),
    ).single;
    expect(open.title, 'Cramps may come back today');
    expect(open.at!.hour, 9);
  });

  test('the daily reminder carries the three check-in buttons', () {
    final r = planReminders(
      settings: const ReminderSettings(dailyLog: true),
      engine: CycleEngine(starts: const [], cycleLength: 28, periodLength: 5),
      goal: 'Track my cycle',
      energyMode: false,
      now: today,
    ).single;
    expect(r.actions.map((a) => a.id), checkInActions.keys);
  });

  test('the notifications centre shows today\'s heads-up', () {
    final d = crampsEveryPeriod();
    final next = d.engine.nextWindow!.likely;
    final n = noticesFor(
      engine: d.engine,
      logs: d.logs,
      reminders: const ReminderSettings(),
      goal: 'Track my cycle',
      now: next,
    );
    expect(
      n.where((e) => e.kind == NoticeKind.headsUp).single.symptom,
      'Cramps',
    );
  });

  test('a check-in button adds the mood and keeps the period day', () async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'starts': [dateKey(today)],
      'logs': jsonEncode({
        dateKey(today): DayLog(flow: 2, symptoms: {'Cramps'}).toJson(),
      }),
    });
    final s = await AppState.load(await PreferencesAppRepository.create());
    expect(await logCheckIn(s, 'checkin_low', today), isTrue);
    expect(await logCheckIn(s, 'something_else', today), isFalse);
    final again = await AppState.load(await PreferencesAppRepository.create());
    final log = again.logFor(today)!;
    expect(log.moods, {'sad'});
    expect(log.flow, 2);
    expect(log.symptoms, {'Cramps'});
    expect(again.isPeriodDay(today), isTrue);
  });
}
