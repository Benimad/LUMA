import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/entities/reminder_settings.dart';

/// The application data stored on the device, independent of its storage format.
class AppData {
  const AppData({
    this.onboarded = false,
    this.displayName = '',
    this.goal = '',
    this.tryingDuration = '',
    this.tryingFeeling = '',
    this.tryingTiming = '',
    this.dueDate,
    this.energyMode = false,
    this.moveMinutes = 20,
    this.foodStyle = 'Everything',
    this.remindersOptIn = false,
    this.healthGoals = const [],
    this.imperialUnits = false,
    this.logOrder = const [],
    this.logHidden = const [],
    this.readThreads = const [],
    this.programId = '',
    this.programDone = const [],
    this.customPills = const [],
    this.reminders = const ReminderSettings(),
    this.localeCode,
    this.avatar,
    this.aiConsent = false,
    this.askDay = '',
    this.askCount = 0,
    this.cycleLength = 28,
    this.periodLength = 5,
    this.periodStarts = const [],
    this.periodDays,
    this.plans = const {},
    this.logs = const {},
  });

  final bool onboarded;
  final String displayName;
  final String goal;
  final String tryingDuration;
  final String tryingFeeling;
  final String tryingTiming;
  final DateTime? dueDate;
  final bool energyMode;
  final int moveMinutes;
  final String foodStyle;

  /// Chosen in onboarding; the reminders feature asks the phone later.
  final bool remindersOptIn;

  /// Health goals picked in onboarding (several allowed).
  final List<String> healthGoals;

  /// lb and °F in the daily log (stored values stay kg and °C).
  final bool imperialUnits;

  /// Daily log category ids in the user's order (empty = default order).
  final List<String> logOrder;

  /// Daily log categories the user hid.
  final List<String> logHidden;

  /// Messages threads already opened (unread dot).
  final List<String> readThreads;

  /// The 7-day program in progress ('' = none) and the days it was done.
  final String programId;
  final List<String> programDone;

  /// Pills the user added to the log ("Other pills").
  final List<String> customPills;

  /// Reminders the user turned on (all off by default).
  final ReminderSettings reminders;

  /// Language chosen in Settings (en, fr…); null follows the phone.
  final String? localeCode;

  /// Profile picture: a key of `profileAvatars`; null shows the initial.
  final String? avatar;

  /// She agreed once that questions go to the AI service (Messages).
  final bool aiConsent;

  /// Questions asked on [askDay] (yyyy-mm-dd), for the free daily limit.
  final String askDay;
  final int askCount;
  final int cycleLength;
  final int periodLength;
  final List<DateTime> periodStarts;

  /// Null on legacy installs: expand their saved starts using periodLength.
  final List<DateTime>? periodDays;
  final Map<String, dynamic> plans;
  final Map<String, DayLog> logs;
}
