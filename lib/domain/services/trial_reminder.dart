import 'package:cycle_app/domain/services/reminder_planner.dart';

/// Never asks permission or sends a late warning. The caller supplies consent.
PlannedReminder? planTrialReminder({
  required DateTime? trialEndsAt,
  required bool allowed,
  required bool discreet,
  required DateTime now,
  ReminderTexts texts = ReminderTexts.english,
}) {
  if (!allowed || trialEndsAt == null) return null;
  final at = trialEndsAt.subtract(const Duration(days: 2)).toLocal();
  if (!at.isAfter(now)) return null;
  return PlannedReminder(
    id: 20,
    title: discreet ? texts.brand : texts.trialTitle,
    body: discreet ? texts.trialQuiet : texts.trialBody,
    at: at,
  );
}
