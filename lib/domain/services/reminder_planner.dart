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

/// The words of every reminder, so the planner stays pure and the app can
/// pass them in the user's language (built from AppLocalizations in
/// `reminderTextsOf`). [english] is the source wording.
class ReminderTexts {
  const ReminderTexts({
    required this.dailyTitle,
    required this.dailyBody,
    required this.dailyQuiet,
    required this.pillTitle,
    required this.pillBody,
    required this.pillQuiet,
    required this.periodSoonTitle,
    required this.periodSoonBody,
    required this.gentle,
    required this.periodStartTitle,
    required this.periodStartBody,
    required this.quickCheckIn,
    required this.fertileTitle,
    required this.fertileBody,
    required this.trialTitle,
    required this.trialBody,
    required this.trialQuiet,
    this.brand = 'LUMA',
  });

  /// The only title discreet reminders use.
  final String brand;
  final String dailyTitle;
  final String dailyBody;
  final String dailyQuiet;
  final String pillTitle;
  final String pillBody;
  final String pillQuiet;
  final String periodSoonTitle;
  final String Function(int days) periodSoonBody;
  final String gentle;
  final String periodStartTitle;
  final String periodStartBody;
  final String quickCheckIn;
  final String fertileTitle;
  final String fertileBody;
  final String trialTitle;
  final String trialBody;
  final String trialQuiet;

  static String _englishSoon(int days) =>
      'It may start in about $days ${days == 1 ? 'day' : 'days'}. '
      'An estimate based on your cycles.';

  static const english = ReminderTexts(
    dailyTitle: 'How do you feel today?',
    dailyBody: 'A 10-second check-in helps LUMA learn your patterns.',
    dailyQuiet: 'Time for your check-in.',
    pillTitle: 'Pill reminder',
    pillBody: 'Time to take your pill.',
    pillQuiet: 'Your daily reminder.',
    periodSoonTitle: 'Your period may start soon',
    periodSoonBody: _englishSoon,
    gentle: 'A gentle reminder from LUMA.',
    periodStartTitle: 'Has your period started?',
    periodStartBody: 'Log it in LUMA and your estimates update right away.',
    quickCheckIn: 'Time for a quick check-in.',
    fertileTitle: 'Your fertile window may start today',
    fertileBody: 'An estimate, not a method of contraception.',
    trialTitle: 'Your free trial ends in 2 days',
    trialBody:
        "Your free trial ends in 2 days. You won't be charged if you cancel "
        'before.',
    trialQuiet: 'A reminder about your account. Open LUMA for details.',
  );
}

/// Turns the settings and the current estimates into notifications. Pure:
/// no plugin, no clock (pass [now]).
List<PlannedReminder> planReminders({
  required ReminderSettings settings,
  required CycleEngine engine,
  required String goal,
  required bool energyMode,
  required DateTime now,
  ReminderTexts texts = ReminderTexts.english,
}) {
  final t = texts;
  final out = <PlannedReminder>[];
  final quiet = settings.discreet;
  DateTime at(DateTime day, int minutes) =>
      DateTime(day.year, day.month, day.day, minutes ~/ 60, minutes % 60);

  if (settings.dailyLog) {
    out.add(
      PlannedReminder(
        id: ReminderIds.dailyLog,
        title: quiet ? t.brand : t.dailyTitle,
        body: quiet ? t.dailyQuiet : t.dailyBody,
        dailyMinutes: settings.dailyLogMinutes,
      ),
    );
  }
  if (settings.pill) {
    out.add(
      PlannedReminder(
        id: ReminderIds.pill,
        title: quiet ? t.brand : t.pillTitle,
        body: quiet ? t.pillQuiet : t.pillBody,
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
          title: quiet ? t.brand : t.periodSoonTitle,
          body: quiet ? t.gentle : t.periodSoonBody(days),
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
          title: quiet ? t.brand : t.periodStartTitle,
          body: quiet ? t.quickCheckIn : t.periodStartBody,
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
          title: quiet ? t.brand : t.fertileTitle,
          body: quiet ? t.gentle : t.fertileBody,
          at: when,
        ),
      );
    }
  }
  return out;
}
