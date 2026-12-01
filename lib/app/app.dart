import 'package:flutter/material.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_flow.dart';
import 'package:cycle_app/app/shell.dart';

/// The app once local data is loaded. Tests pump this directly, without the
/// launch animation.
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
        scrollBehavior: const LumaScrollBehavior(),
        home: state.onboarded
            ? Shell(state: state)
            : OnboardingFlow(state: state),
      ),
    );
  }
}
