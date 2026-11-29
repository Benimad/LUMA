import 'package:flutter/material.dart';

import 'app_state.dart';
import 'screens/onboarding_screen.dart';
import 'screens/shell.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = await AppState.load();
  runApp(CycleApp(state: state));
}

class CycleApp extends StatelessWidget {
  const CycleApp({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => MaterialApp(
        title: 'LUMA',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: state.onboarded
            ? Shell(state: state)
            : OnboardingScreen(state: state),
      ),
    );
  }
}
