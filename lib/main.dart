import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter/widgets.dart';

import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/revenuecat_billing_service.dart';

import 'package:cycle_app/app/app.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/backup_controller.dart';
import 'package:cycle_app/application/check_in.dart';
import 'package:cycle_app/application/health_controller.dart';
import 'package:cycle_app/data/health/health_service.dart';
import 'package:cycle_app/application/reminder_sync.dart';
import 'package:cycle_app/application/widget_sync.dart';
import 'package:cycle_app/data/account/account_service.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/data/remote/supabase_setup.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/l10n/l10n.dart';
import 'package:cycle_app/features/splash/presentation/launch_gate.dart';

export 'package:cycle_app/app/app.dart';

void main() => runPetaly();

/// Starts the app. [billingOverride] replaces RevenueCat (screenshot build
/// only, `lib/main_screenshots.dart`); [beforeLoad] runs before the saved
/// data is read.
void runPetaly({
  BillingService? billingOverride,
  Future<void> Function()? beforeLoad,
}) {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    LaunchGate<AppState>(
      startup: () async {
        // AI answers (Messages) need Supabase: the provider key stays there.
        if (await initSupabase()) {
          AskService.instance = const SupabaseAskService();
          AccountService.instance = SupabaseAccountService();
        }
        await beforeLoad?.call();
        BillingService billing =
            billingOverride ?? const UnavailableBillingService();
        if (billingOverride == null) {
          try {
            billing = await RevenueCatBillingService.create().timeout(
              const Duration(seconds: 8),
            );
          } catch (_) {
            // Store configuration/network failure never prevents tracking.
          }
        }
        final state = await AppState.load(
          await PreferencesAppRepository.create(),
          billing: billing,
        );
        unawaited(state.refreshBilling());
        // Reminders: set up quietly (no permission prompt here), then kept
        // in step with the settings and the estimates.
        try {
          final l = lookupAppLocalizations(reminderLocale(state.localeCode));
          ReminderScheduler.instance = await LocalReminderScheduler.create(
            checkIn: (good: l.ciGood, okay: l.ciOkay, low: l.ciLow),
          );
          // A check-in button tapped while Petaly is open: log it live.
          LocalReminderScheduler.onAction = (id) async {
            if (await logCheckIn(state, id, DateTime.now())) {
              HapticFeedback.lightImpact();
            }
          };
        } catch (_) {
          // No notifications on this device: the app works without them.
        }
        ReminderSync(state, ReminderScheduler.instance);
        // Home-screen widget: today's cycle day, phase and next period.
        WidgetSync(state);
        // Apple Health / Health Connect (read only, when connected).
        HealthService.instance = PluginHealthService();
        final health = HealthController.instance = HealthController(
          state,
          HealthService.instance,
          await SharedPreferences.getInstance(),
        );
        unawaited(health.refresh());
        // A check-in logged from a notification while Petaly was in the
        // background wrote to disk directly: read it back on return.
        AppLifecycleListener(
          onResume: () async {
            await (await SharedPreferences.getInstance()).reload();
            await state.reload();
            unawaited(health.refresh());
          },
        );
        // Optional account backup: only does something once signed in.
        BackupController.instance = BackupController(
          state,
          AccountService.instance,
          await SharedPreferences.getInstance(),
        );
        return state;
      },
      onReady: (state) => CycleApp(state: state),
    ),
  );
}
