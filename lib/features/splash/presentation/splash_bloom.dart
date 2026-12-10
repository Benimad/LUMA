import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The launch animation (design/DESIGN.md 8.0.1, v2 2026-12-10). On a cream
/// background a soft blush glow breathes in, the petal opens from its base
/// while turning into place, the dot drops onto its spot with a little
/// bounce, then the wordmark and tagline rise in.
///
/// Calls [onCompleted] once, when the last frame is on screen. With reduce
/// motion on, it draws the final frame and completes at once.
class SplashBloom extends StatefulWidget {
  const SplashBloom({super.key, required this.onCompleted, this.l10n});

  final VoidCallback onCompleted;

  /// Strings to show. The launch layer sits above MaterialApp, so it passes
  /// them in; when null, the nearest [Localizations] are used.
  final AppLocalizations? l10n;

  /// Splash colour; the native launch screen uses the same (pubspec).
  static const background = Color(0xFFFFF7F9);

  static const duration = Duration(milliseconds: _totalMs);
  static const _totalMs = 1700;

  @override
  State<SplashBloom> createState() => _SplashBloomState();
}

class _SplashBloomState extends State<SplashBloom>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: SplashBloom.duration,
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onCompleted();
      });
    } else {
      _c.forward().then((_) {
        if (mounted) widget.onCompleted();
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// Progress of the slice [startMs, endMs] of the timeline, curved.
  double _slice(int startMs, int endMs, Curve curve) {
    final ms = _c.value * SplashBloom._totalMs;
    final t = ((ms - startMs) / (endMs - startMs)).clamp(0.0, 1.0);
    return curve.transform(t);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n ?? context.l10n;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final glow = _slice(0, 900, Curves.easeOut);
        final petal = _slice(120, 820, Curves.easeOutBack);
        final turn = 1 - _slice(120, 900, Curves.easeOutCubic);
        final dotIn = _slice(640, 900, Curves.easeOut);
        final dotFall = 1 - _slice(640, 1180, Curves.bounceOut);
        final word = _slice(880, 1350, Curves.easeOutCubic);
        final tagline = _slice(1080, 1550, Curves.easeOut);

        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: SplashBloom.background),
            // A rose glow behind the mark.
            Opacity(
              opacity: glow,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -0.22),
                    radius: 0.75,
                    colors: [Color(0xFFF9DCE6), SplashBloom.background],
                  ),
                ),
              ),
            ),
            Align(
              alignment: const Alignment(0, -0.12),
              child: Semantics(
                container: true,
                label: l10n.onbSplashOpening,
                child: ExcludeSemantics(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.rotate(
                        angle: -28 * math.pi / 180 * turn,
                        child: LumaMark(
                          size: 118,
                          petal: petal,
                          dot: dotIn,
                          dotDrop: dotFall,
                        ),
                      ),
                      const SizedBox(height: 26),
                      Opacity(
                        opacity: word,
                        child: Transform.translate(
                          offset: Offset(0, 14 * (1 - word)),
                          child: Text(
                            'Petaly',
                            style: TextStyle(
                              fontFamily: AppFonts.heading,
                              fontWeight: FontWeight.w500,
                              fontSize: 40,
                              height: 1,
                              letterSpacing: 3 - 3.6 * word,
                              color: LumaMark.wine,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Opacity(
                        opacity: tagline,
                        child: Text(
                          l10n.onbSplashTagline,
                          style: AppText.bodySmall.copyWith(
                            color: LumaMark.wine.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
