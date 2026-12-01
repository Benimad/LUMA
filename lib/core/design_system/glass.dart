// Glass system, design/DESIGN.md section 4.1.
//
// Rules: glass only on layers that float over content (nav pill, dock,
// sheets, popovers). Never on a card in the page flow, never full screen,
// never two glass layers stacked.

import 'dart:ui' show ImageFilter;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';

enum GlassTier {
  /// Nav pill, Today dock, popovers. Blur 20, white 72%.
  bar(sigma: 20, fill: Color(0xB8FFFFFF), solidFill: Color(0xFFFFFFFF)),

  /// Bottom sheets, time picker, launch error card. Blur 28, white 88%.
  panel(sigma: 28, fill: Color(0xE0FFFFFF), solidFill: Color(0xFFFFFBF8));

  const GlassTier({
    required this.sigma,
    required this.fill,
    required this.solidFill,
  });

  final double sigma;
  final Color fill;
  final Color solidFill;
}

abstract final class AppGlass {
  /// Dark, faint outer edge: a white edge disappears on a light screen.
  static const edge = Color(0x14493D48);

  /// "Light on the rim", 1px inside the edge.
  static const highlight = Color(0xA6FFFFFF);
}

/// A frosted layer that floats above content.
///
/// Falls back to a solid fill with the same size and shape when the phone's
/// high-contrast setting is on, or when [solid] is true (the future
/// "Reduce transparency" switch).
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.tier = GlassTier.bar,
    this.borderRadius = AppRadii.popoverBorder,
    this.padding = EdgeInsets.zero,
    this.solid = false,
  });

  final Widget child;
  final GlassTier tier;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry padding;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final highContrast = MediaQuery.highContrastOf(context);
    final useSolid = solid || highContrast;

    final rim = Container(
      decoration: ShapeDecoration(
        color: useSolid ? tier.solidFill : tier.fill,
        shape: RoundedSuperellipseBorder(
          borderRadius: borderRadius,
          side: BorderSide(
            color: highContrast
                ? AppColors.outline
                : (useSolid ? AppColors.hairline : AppGlass.edge),
          ),
        ),
      ),
      // Inner highlight sits 1px inside the edge.
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: useSolid
            ? null
            : ShapeDecoration(
                shape: RoundedSuperellipseBorder(
                  borderRadius:
                      borderRadius - const BorderRadius.all(Radius.circular(1)),
                  side: const BorderSide(color: AppGlass.highlight),
                ),
              ),
        padding: padding,
        child: child,
      ),
    );

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: ShapeDecoration(
          shape: RoundedSuperellipseBorder(borderRadius: borderRadius),
          shadows: AppShadows.float,
        ),
        child: ClipRSuperellipse(
          borderRadius: borderRadius,
          child: useSolid
              ? rim
              : BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: tier.sigma,
                    sigmaY: tier.sigma,
                  ),
                  child: rim,
                ),
        ),
      ),
    );
  }
}

/// The static background the glass blurs: a base colour plus three soft
/// pastel blobs. The top-right blob follows the cycle phase.
/// Painted once and cached; it never animates by itself.
class GlassWash extends StatelessWidget {
  const GlassWash({super.key, this.phase, this.base = AppColors.cream});

  final Phase? phase;
  final Color base;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _WashPainter(tint: washTint(phase), base: base),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _WashPainter extends CustomPainter {
  const _WashPainter({required this.tint, required this.base});

  final Color tint;
  final Color base;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = base);
    _blob(
      canvas,
      Offset(size.width * 0.95, size.height * 0.06),
      220,
      tint,
      .55,
    );
    _blob(
      canvas,
      Offset(size.width * 0.02, size.height * 0.48),
      200,
      AppColors.phaseFertile,
      .45,
    );
    _blob(
      canvas,
      Offset(size.width * 0.92, size.height * 0.92),
      220,
      AppColors.phaseFollicular,
      .40,
    );
  }

  void _blob(Canvas canvas, Offset c, double r, Color color, double alpha) {
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_WashPainter old) => old.tint != tint || old.base != base;
}
