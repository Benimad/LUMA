import 'package:cycle_app/domain/entities/day_log.dart';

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
    this.cycleLength = 28,
    this.periodLength = 5,
    this.periodStarts = const [],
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
  final int cycleLength;
  final int periodLength;
  final List<DateTime> periodStarts;
  final Map<String, dynamic> plans;
  final Map<String, DayLog> logs;
}
