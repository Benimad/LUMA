import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart';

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
        // One Liquid Glass host above the navigator (pattern from the nodo
        // app), so every screen, sheet and dialog can use real glass.
        builder: (context, navigator) => GlassHost(
          backdrop: const Color(0xFFFCEAF0),
          finish: GlassFinish.regularLight,
          resolution: const ProxyResolution.half(),
          child: navigator!,
        ),
        home: state.onboarded
            ? Shell(state: state)
            : OnboardingFlow(state: state),
      ),
    );
  }
}
