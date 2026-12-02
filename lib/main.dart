import 'package:flutter/widgets.dart';

import 'dart:async';

import 'package:cycle_app/data/billing/billing_service.dart';
import 'package:cycle_app/data/billing/revenuecat_billing_service.dart';

import 'package:cycle_app/app/app.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/data/notifications/reminder_scheduler.dart';
import 'package:cycle_app/data/remote/supabase_setup.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/splash/presentation/launch_gate.dart';

export 'package:cycle_app/app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    LaunchGate<AppState>(
      startup: () async {
        // AI answers (Messages) need Supabase: the provider key stays there.
        if (await initSupabase()) {
          AskService.instance = const SupabaseAskService();
        }
        BillingService billing = const UnavailableBillingService();
        try {
          billing = await RevenueCatBillingService.create().timeout(
            const Duration(seconds: 8),
          );
        } catch (_) {
          // Store configuration/network failure never prevents local tracking.
        }
        final state = await AppState.load(
          await PreferencesAppRepository.create(),
          billing: billing,
        );
        unawaited(state.refreshBilling());
        // Reminders: set up quietly (no permission prompt here), then kept
        // in step with the settings and the estimates.
        try {
          ReminderScheduler.instance = await LocalReminderScheduler.create();
        } catch (_) {
          // No notifications on this device: the app works without them.
        }
        ReminderSync(state, ReminderScheduler.instance);
        return state;
      },
      onReady: (state) => CycleApp(state: state),
    ),
  );
}
