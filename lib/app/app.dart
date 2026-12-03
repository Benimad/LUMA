import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, Intl;
import 'package:g1455/g1455.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_flow.dart';
import 'package:cycle_app/app/shell.dart';
import 'package:cycle_app/l10n/l10n.dart';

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
        title: 'Petaly',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        scrollBehavior: const LumaScrollBehavior(),
        // The phone's language, unless the user picked one in Settings.
        locale: state.localeCode == null ? null : Locale(state.localeCode!),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeListResolutionCallback: (device, _) => resolveAppLocale(device),
        // One Liquid Glass host above the navigator (pattern from the nodo
        // app), so every screen, sheet and dialog can use real glass.
        builder: (context, navigator) {
          // Dates (DateFormat) follow the app language too.
          Intl.defaultLocale = Localizations.localeOf(context).languageCode;
          // Arabic: Latin digits everywhere (usual in Morocco, and the same
          // digits as the numbers we print ourselves).
          DateFormat.useNativeDigitsByDefaultFor('ar', false);
          return GlassHost(
            backdrop: const Color(0xFFFCEAF0),
            finish: GlassFinish.regularLight,
            resolution: const ProxyResolution.half(),
            child: navigator!,
          );
        },
        home: state.onboarded
            ? Shell(state: state)
            : OnboardingFlow(state: state),
      ),
    );
  }
}
