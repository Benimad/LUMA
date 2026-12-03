import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The launch animation (design/DESIGN.md 8.0): the wash fades in, the
/// Petaly mark turns into place while its petals open one by one, the lavender
/// petal lifts, then the wordmark and tagline rise in.
///
/// Calls [onCompleted] once, when the last frame is on screen. With reduce
/// motion on, it draws the final frame and completes at once.
class SplashBloom extends StatefulWidget {
  const SplashBloom({super.key, required this.onCompleted, this.l10n});

  final VoidCallback onCompleted;

  /// Strings to show. The launch layer sits above MaterialApp, so it passes
  /// them in; when null, the nearest [Localizations] are used.
  final AppLocalizations? l10n;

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
        final wash = _slice(0, 700, Curves.easeOut);
        final turn = 1 - _slice(0, 1000, Curves.easeOutCubic);
        final petals = [
          for (var i = 0; i < LumaMark.petalCount; i++)
            _slice(80 + 90 * i, 500 + 90 * i, Curves.easeOutBack),
        ];
        final lift = _slice(950, 1250, Curves.easeOutCubic);
        final word = _slice(700, 1250, Curves.easeOutCubic);
        final tagline = _slice(900, 1450, Curves.easeOut);

        return Stack(
          fit: StackFit.expand,
          children: [
            Opacity(opacity: wash, child: const GlassWash()),
            Align(
              alignment: const Alignment(0, -0.1),
              child: Semantics(
                container: true,
                label: l10n.onbSplashOpening,
                child: ExcludeSemantics(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.rotate(
                        angle: -40 * math.pi / 180 * turn,
                        child: LumaMark(petals: petals, lift: lift),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Opacity(
                        opacity: word,
                        child: Transform.translate(
                          offset: Offset(0, 14 * (1 - word)),
                          child: Text(
                            'Petaly',
                            style: AppText.headline.copyWith(
                              fontSize: 32,
                              height: 1,
                              letterSpacing: 14 - 8 * word,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Opacity(
                        opacity: tagline,
                        child: Text(
                          l10n.onbSplashTagline,
                          style: AppText.onGlass(AppText.bodySmall),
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
