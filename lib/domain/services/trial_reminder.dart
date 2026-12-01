import 'package:cycle_app/domain/services/reminder_planner.dart';

/// Never asks permission or sends a late warning. The caller supplies consent.
PlannedReminder? planTrialReminder({
  required DateTime? trialEndsAt,
  required bool allowed,
  required bool discreet,
  required DateTime now,
}) {
  if (!allowed || trialEndsAt == null) return null;
  final at = trialEndsAt.subtract(const Duration(days: 2)).toLocal();
  if (!at.isAfter(now)) return null;
  return PlannedReminder(
    id: 20,
    title: discreet ? 'LUMA' : 'Your free trial ends in 2 days',
    body: discreet ? 'A reminder about your account. Open LUMA for details.' : "Your free trial ends in 2 days. You won't be charged if you cancel before.",
    at: at,
  );
}
