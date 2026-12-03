import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';

/// Logs the mood of a check-in button (DESIGN.md 34): adds it to today's
/// log, keeping everything else (period days included). Returns whether a
/// mood was logged.
Future<bool> logCheckIn(AppState state, String actionId, DateTime now) async {
  final mood = checkInActions[actionId];
  if (mood == null) return false;
  final day = dateOnly(now);
  final log = state.logFor(day)?.copy() ?? DayLog();
  log.moods = {...log.moods, mood};
  await state.saveLog(day, log);
  return true;
}

/// A check-in button tapped while the app is closed: runs in a background
/// isolate, writes straight to the saved data.
@pragma('vm:entry-point')
Future<void> checkInInBackground(NotificationResponse response) async {
  DartPluginRegistrant.ensureInitialized();
  final id = response.actionId;
  if (id == null || !checkInActions.containsKey(id)) return;
  final state = await AppState.load(await PreferencesAppRepository.create());
  await logCheckIn(state, id, DateTime.now());
}
