import 'dart:async';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/domain/services/trial_reminder.dart';

/// Keeps the phone's scheduled reminders in step with the settings and the
/// estimates: logging a period moves "period soon" right away.
class ReminderSync {
  ReminderSync(this.state, this.scheduler) {
    state.addListener(_changed);
    _changed();
  }

  final AppState state;
  final ReminderScheduler scheduler;
  Timer? _debounce;
  String? _last;

  void _changed() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), sync);
  }

  /// Plans and applies, skipping when nothing changed.
  Future<void> sync({DateTime? now}) async {
    final plan = state.onboarded
        ? planReminders(
            settings: state.reminders,
            engine: state.engine,
            goal: state.goal,
            energyMode: state.energyMode,
            now: now ?? DateTime.now(),
          )
        : const <PlannedReminder>[];
    final trial = planTrialReminder(
      trialEndsAt: state.isPremium ? state.billingStatus.trialEndsAt : null,
      allowed: state.onboarded && state.reminders.anyOn,
      discreet: state.reminders.discreet,
      now: now ?? DateTime.now(),
    );
    final combined = [...plan, ?trial];
    final signature = combined.join('\n');
    if (signature == _last) return;
    _last = signature;
    try {
      await scheduler.apply(combined);
    } catch (_) {
      _last = null; // try again on the next change
    }
  }

  void dispose() {
    _debounce?.cancel();
    state.removeListener(_changed);
  }
}
