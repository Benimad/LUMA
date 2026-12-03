import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'package:cycle_app/application/check_in.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';

/// Shows reminders on the phone. Swappable so tests run without a plugin.
abstract class ReminderScheduler {
  /// Asks the phone for permission. Only called after the user turns a
  /// reminder on (never at launch). True when allowed.
  Future<bool> requestPermission();

  /// Replaces every scheduled reminder with [reminders].
  Future<void> apply(List<PlannedReminder> reminders);

  /// The one the app uses; a no-op until [LocalReminderScheduler.create].
  static ReminderScheduler instance = NoopReminderScheduler();
}

/// Tests, web and desktop: remembers what it was given, shows nothing.
class NoopReminderScheduler implements ReminderScheduler {
  NoopReminderScheduler({this.allow = true});

  bool allow;
  List<PlannedReminder> applied = const [];
  int permissionRequests = 0;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return allow;
  }

  @override
  Future<void> apply(List<PlannedReminder> reminders) async =>
      applied = List.of(reminders);
}

/// iOS and Android local notifications (no server, nothing leaves the
/// phone).
class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler._(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;

  /// Called when a check-in button is tapped while the app is running.
  static Future<void> Function(String actionId)? onAction;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'reminders',
      'Reminders',
      channelDescription: 'Only the reminders you turn on in Petaly.',
    ),
    iOS: DarwinNotificationDetails(),
  );

  /// [checkIn] are the check-in button labels in the app language (iOS
  /// registers them once, at start).
  static Future<ReminderScheduler> create({
    ({String good, String okay, String low})? checkIn,
  }) async {
    if (kIsWeb ||
        !(defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.android)) {
      return NoopReminderScheduler();
    }
    tzdata.initializeTimeZones();
    try {
      final local = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(local.identifier));
    } catch (_) {
      // Unknown zone: tz.local stays UTC; times may be off by the offset.
    }
    final plugin = FlutterLocalNotificationsPlugin();
    await plugin.initialize(
      settings: InitializationSettings(
        android: const AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Never ask at launch: only when the user turns a reminder on.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestSoundPermission: false,
          requestBadgePermission: false,
          notificationCategories: [
            DarwinNotificationCategory(
              checkInCategory,
              actions: [
                DarwinNotificationAction.plain(
                  'checkin_good',
                  checkIn?.good ?? '😊',
                ),
                DarwinNotificationAction.plain(
                  'checkin_okay',
                  checkIn?.okay ?? '😐',
                ),
                DarwinNotificationAction.plain(
                  'checkin_low',
                  checkIn?.low ?? '😔',
                ),
              ],
            ),
          ],
        ),
      ),
      onDidReceiveNotificationResponse: (r) async {
        final id = r.actionId;
        if (id != null && id.isNotEmpty) await onAction?.call(id);
      },
      onDidReceiveBackgroundNotificationResponse: checkInInBackground,
    );
    return LocalReminderScheduler._(plugin);
  }

  @override
  Future<bool> requestPermission() async {
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (ios != null) {
      return await ios.requestPermissions(alert: true, sound: true) ?? false;
    }
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.requestNotificationsPermission() ?? false;
  }

  @override
  Future<void> apply(List<PlannedReminder> reminders) async {
    await _plugin.cancelAll();
    final now = tz.TZDateTime.now(tz.local);
    for (final r in reminders) {
      final tz.TZDateTime when;
      if (r.dailyMinutes != null) {
        var next = tz.TZDateTime(
          tz.local,
          now.year,
          now.month,
          now.day,
          r.dailyMinutes! ~/ 60,
          r.dailyMinutes! % 60,
        );
        if (!next.isAfter(now)) next = next.add(const Duration(days: 1));
        when = next;
      } else {
        final at = r.at!;
        when = tz.TZDateTime(
          tz.local,
          at.year,
          at.month,
          at.day,
          at.hour,
          at.minute,
        );
        if (!when.isAfter(now)) continue;
      }
      await _plugin.zonedSchedule(
        id: r.id,
        scheduledDate: when,
        notificationDetails: r.actions.isEmpty
            ? _details
            : NotificationDetails(
                android: AndroidNotificationDetails(
                  'reminders',
                  'Reminders',
                  channelDescription:
                      'Only the reminders you turn on in Petaly.',
                  actions: [
                    for (final a in r.actions)
                      // Logged in the background, the app stays closed.
                      AndroidNotificationAction(
                        a.id,
                        a.label,
                        showsUserInterface: false,
                        cancelNotification: true,
                      ),
                  ],
                ),
                iOS: const DarwinNotificationDetails(
                  categoryIdentifier: checkInCategory,
                ),
              ),
        // Inexact: no exact-alarm permission; a few minutes late is fine.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: r.title,
        body: r.body,
        matchDateTimeComponents: r.dailyMinutes != null
            ? DateTimeComponents.time
            : null,
      );
    }
  }
}
