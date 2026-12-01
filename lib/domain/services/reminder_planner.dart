import 'package:cycle_app/domain/entities/reminder_settings.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// One notification to schedule: either once [at], or every day at
/// [dailyMinutes].
class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.title,
    required this.body,
    this.at,
    this.dailyMinutes,
  }) : assert((at == null) != (dailyMinutes == null));

  final int id;
  final String title;
  final String body;
  final DateTime? at;
  final int? dailyMinutes;

  @override
  String toString() => '$id|$title|$body|$at|$dailyMinutes';
}

/// Stable ids, so rescheduling replaces instead of duplicating.
abstract final class ReminderIds {
  static const dailyLog = 1;
  static const pill = 2;
  static const periodSoon = 10;
  static const periodStart = 11;
  static const fertile = 12;
}

/// Turns the settings and the current estimates into notifications. Pure:
/// no plugin, no clock (pass [now]).
List<PlannedReminder> planReminders({
  required ReminderSettings settings,
  required CycleEngine engine,
  required String goal,
  required bool energyMode,
  required DateTime now,
}) {
  final out = <PlannedReminder>[];
  final quiet = settings.discreet;
  DateTime at(DateTime day, int minutes) =>
      DateTime(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);

  if (settings.dailyLog) {
    out.add(
      PlannedReminder(
        id: ReminderIds.dailyLog,
        title: quiet ? 'LUMA' : 'How do you feel today?',
        body: quiet
            ? 'Time for your check-in.'
            : 'A 10-second check-in helps LUMA learn your patterns.',
        dailyMinutes: settings.dailyLogMinutes,
      ),
    );
  }
  if (settings.pill) {
    out.add(
      PlannedReminder(
        id: ReminderIds.pill,
        title: quiet ? 'LUMA' : 'Pill reminder',
        body: quiet ? 'Your daily reminder.' : 'Time to take your pill.',
        dailyMinutes: settings.pillMinutes,
      ),
    );
  }

  // Cycle reminders need an estimate, and none make sense in pregnancy.
  if (goal == 'Follow my pregnancy') return out;
  final window = engine.nextWindow;
  if (window == null) return out;

  if (settings.periodSoon) {
    // With a wide window, warn ahead of its first day, not the likely day.
    final base = window.confidence.index <= Confidence.low.index
        ? window.earliest
        : window.likely;
    final days = settings.periodSoonDays;
    final when = at(addDays(base, -days), settings.cycleMinutes);
    if (when.isAfter(now)) {
      out.add(
        PlannedReminder(
          id: ReminderIds.periodSoon,
          title: quiet ? 'LUMA' : 'Your period may start soon',
          body: quiet
              ? 'A gentle reminder from LUMA.'
              : 'It may start in about $days ${days == 1 ? 'day' : 'days'}. '
                    'An estimate based on your cycles.',
          at: when,
        ),
      );
    }
  }

  if (settings.periodStart) {
    final when = at(window.likely, settings.cycleMinutes);
    if (when.isAfter(now)) {
      out.add(
        PlannedReminder(
          id: ReminderIds.periodStart,
          title: quiet ? 'LUMA' : 'Has your period started?',
          body: quiet
              ? 'Time for a quick check-in.'
              : 'Log it in LUMA and your estimates update right away.',
          at: when,
        ),
      );
    }
  }

  if (settings.fertile && !energyMode) {
    final ovulation = addDays(window.likely, -CycleEngine.lutealLength);
    final when = at(addDays(ovulation, -5), settings.cycleMinutes);
    if (when.isAfter(now)) {
      out.add(
        PlannedReminder(
          id: ReminderIds.fertile,
          title: quiet ? 'LUMA' : 'Your fertile window may start today',
          body: quiet
              ? 'A gentle reminder from LUMA.'
              : 'An estimate, not a method of contraception.',
          at: when,
        ),
      );
    }
  }
  return out;
}
