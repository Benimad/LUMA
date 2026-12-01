import 'package:flutter/widgets.dart';

import 'package:cycle_app/app/app.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/reminder_sync.dart';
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
        await initSupabase();
        final state = await AppState.load(
          await PreferencesAppRepository.create(),
        );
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
