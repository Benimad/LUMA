import 'dart:async';
import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/domain/services/heads_up.dart';
import 'package:cycle_app/domain/services/reminder_planner.dart';
import 'package:cycle_app/domain/services/trial_reminder.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Reminder words in the language [l] (notifications have no BuildContext).
ReminderTexts reminderTextsOf(AppLocalizations l) => ReminderTexts(
  dailyTitle: l.notifDailyTitle,
  dailyBody: l.notifDailyBody,
  dailyQuiet: l.notifDailyQuiet,
  pillTitle: l.notifPillTitle,
  pillBody: l.notifPillBody,
  pillQuiet: l.notifPillQuiet,
  periodSoonTitle: l.notifPeriodSoonTitle,
  periodSoonBody: l.notifPeriodSoonBody,
  gentle: l.notifGentle,
  periodStartTitle: l.notifPeriodStartTitle,
  periodStartBody: l.notifPeriodStartBody,
  quickCheckIn: l.notifQuickCheckIn,
  fertileTitle: l.notifFertileTitle,
  fertileBody: l.notifFertileBody,
  trialTitle: l.notifTrialTitle,
  trialBody: l.notifTrialBody,
  trialQuiet: l.notifTrialQuiet,
  patternTitle: (s) => l.notifPatternTitle(symptomLabel(l, s)),
  patternBody: l.notifPatternBody,
  checkInGood: l.ciGood,
  checkInOkay: l.ciOkay,
  checkInLow: l.ciLow,
);

/// The app language: the one picked in Settings, else the phone's.
Locale reminderLocale(String? localeCode) => localeCode != null
    ? Locale(localeCode)
    : resolveAppLocale(PlatformDispatcher.instance.locales);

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
  /// Re-plans on every state change, so a new language (Settings →
  /// Language) changes the scheduled text too: the words are part of the
  /// signature below.
  Future<void> sync({DateTime? now}) async {
    final texts = reminderTextsOf(
      lookupAppLocalizations(reminderLocale(state.localeCode)),
    );
    final plan = state.onboarded
        ? planReminders(
            settings: state.reminders,
            engine: state.engine,
            goal: state.goal,
            energyMode: state.energyMode,
            now: now ?? DateTime.now(),
            texts: texts,
            headsUps: state.reminders.patterns
                ? headsUps(
                    engine: state.engine,
                    logs: state.logs,
                    today: now ?? DateTime.now(),
                  )
                : const [],
          )
        : const <PlannedReminder>[];
    final trial = planTrialReminder(
      trialEndsAt: state.isPremium ? state.billingStatus.trialEndsAt : null,
      allowed: state.onboarded && state.reminders.anyOn,
      discreet: state.reminders.discreet,
      now: now ?? DateTime.now(),
      texts: texts,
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
