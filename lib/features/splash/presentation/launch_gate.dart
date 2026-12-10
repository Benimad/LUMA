import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/splash/presentation/splash_bloom.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The first thing the app draws (design/DESIGN.md 8.0). Pattern adapted from
/// the team's nodo app.
///
/// The native launch screen is a plain colour, so Flutter's first frame (same
/// colour) replaces it with no jump. [startup] runs while [SplashBloom]
/// plays. When it finishes, the real app ([onReady]) is built underneath the
/// opaque launch layer, gets [settleTime] to draw its first frames, and the
/// layer fades out on top of it.
///
/// If [startup] throws or takes longer than [startupTimeout], the launch
/// layer stays and shows a "Try again" card that runs [startup] again.
class LaunchGate<T> extends StatefulWidget {
  const LaunchGate({
    super.key,
    required this.startup,
    required this.onReady,
    this.settleTime = const Duration(milliseconds: 300),
    this.fadeDuration = const Duration(milliseconds: 450),
    this.startupTimeout = const Duration(seconds: 15),
  });

  /// Called once on launch and again on every retry.
  final Future<T> Function() startup;
  final Widget Function(T result) onReady;
  final Duration settleTime;
  final Duration fadeDuration;
  final Duration startupTimeout;

  @override
  State<LaunchGate<T>> createState() => _LaunchGateState<T>();
}

class _LaunchGateState<T> extends State<LaunchGate<T>>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
    vsync: this,
    duration: widget.fadeDuration,
    value: 1,
  );

  Widget? _app;
  Object? _error;
  bool _retrying = false;
  int _attempt = 0;
  bool _settled = false;
  bool _bloomDone = false;
  bool _overlayGone = false;
  Timer? _settleTimer;

  @override
  void initState() {
    super.initState();
    _run();
  }

  void _run() {
    // Results of an earlier (timed-out) attempt are ignored.
    final attempt = ++_attempt;
    Future.sync(widget.startup)
        .timeout(widget.startupTimeout)
        .then(
          (result) {
            if (!mounted || attempt != _attempt) return;
            setState(() {
              _app = widget.onReady(result);
              _error = null;
              _retrying = false;
            });
            _settleTimer = Timer(widget.settleTime, () {
              _settled = true;
              _maybeReveal();
            });
          },
          onError: (Object error, StackTrace stack) {
            FlutterError.reportError(
              FlutterErrorDetails(
                exception: error,
                stack: stack,
                library: 'launch',
                context: ErrorDescription('while opening the app'),
              ),
            );
            if (mounted && attempt == _attempt) {
              setState(() {
                _error = error;
                _retrying = false;
              });
            }
          },
        );
  }

  void _retry() {
    setState(() => _retrying = true);
    _run();
  }

  void _maybeReveal() {
    if (!mounted || !_settled || !_bloomDone) return;
    _fade.reverse().then((_) {
      if (mounted) setState(() => _overlayGone = true);
    });
  }

  @override
  void dispose() {
    _settleTimer?.cancel();
    _fade.dispose();
    super.dispose();
  }

  /// The launch layer sits above MaterialApp (no Localizations yet), so it
  /// follows the phone's language directly.
  AppLocalizations get _l10n => lookupAppLocalizations(
    resolveAppLocale(WidgetsBinding.instance.platformDispatcher.locales),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = _l10n;
    return Stack(
      textDirection: TextDirection.ltr,
      fit: StackFit.expand,
      children: [
        ColoredBox(color: AppColors.cream),
        ?_app,
        if (!_overlayGone)
          // Blocks taps on the app underneath while the layer is visible.
          Listener(
            behavior: HitTestBehavior.opaque,
            // Dark status bar icons on the light splash.
            child: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: FadeTransition(
                opacity: CurvedAnimation(parent: _fade, curve: Curves.easeOut),
                child: Directionality(
                  textDirection: l10n.localeName == 'ar'
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: DefaultTextStyle(
                    style: AppText.body,
                    child: ColoredBox(
                      color: SplashBloom.background,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          SplashBloom(
                            l10n: l10n,
                            onCompleted: () {
                              _bloomDone = true;
                              _maybeReveal();
                            },
                          ),
                          if (_error != null)
                            Align(
                              alignment: const Alignment(0, 0.82),
                              child: _LaunchErrorCard(
                                l10n: l10n,
                                error: _error!,
                                retrying: _retrying,
                                onRetry: _retry,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Shown when startup fails. It sits outside MaterialApp, so it only uses
/// plain widgets and the design-system components.
class _LaunchErrorCard extends StatelessWidget {
  const _LaunchErrorCard({
    required this.l10n,
    required this.error,
    required this.retrying,
    required this.onRetry,
  });

  final AppLocalizations l10n;
  final Object error;
  final bool retrying;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: LumaGlass(
          tier: LumaGlassTier.panel,
          borderRadius: AppRadii.cardBorder,
          padding: const EdgeInsets.all(AppSpacing.cardPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  LumaIcon(Ix.warning, size: 20, color: AppColors.error),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.onbSplashErrorTitle,
                      style: AppText.titleSmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.onbSplashErrorBody,
                style: AppText.onGlass(AppText.bodySmall),
              ),
              // The real error helps during development only.
              if (kDebugMode) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$error',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.onGlass(AppText.caption),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              LumaButton(
                label: l10n.onbSplashTryAgain,
                loading: retrying,
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
