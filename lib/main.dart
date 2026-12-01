import 'package:flutter/widgets.dart';

import 'package:cycle_app/app/app.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/splash/presentation/launch_gate.dart';

export 'package:cycle_app/app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    LaunchGate<AppState>(
      startup: () async =>
          AppState.load(await PreferencesAppRepository.create()),
      onReady: (state) => CycleApp(state: state),
    ),
  );
}
