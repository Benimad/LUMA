import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The Petaly mark (v2, 2026-12-10; DESIGN.md 8.0): one tilted petal and one
/// small dot, the same shapes as the app icon (`assets/brand/petaly_mark.svg`).
/// Drawn in code so it stays sharp at any size and can animate.
///
/// [petal] grows the petal from its base (0 = hidden, 1 = full, a little above
/// 1 is fine for an overshoot). [dot] grows the dot and [dotDrop] lifts it
/// above its place (1 = one dot-diameter up, 0 = in place). The defaults draw
/// the finished mark.
///
/// Colours: on the wine splash and icon use [LumaMark.onWine]; on light
/// surfaces the defaults (wine petal, deep rose dot) apply.
class LumaMark extends StatelessWidget {
  const LumaMark({
    super.key,
    this.size = 112,
    this.petal = 1,
    this.dot = 1,
    this.dotDrop = 0,
    this.petalColor = wine,
    this.dotColor = deepRose,
  });

  /// Rose petal and rose dot, for the wine background.
  const LumaMark.onWine({
    super.key,
    this.size = 112,
    this.petal = 1,
    this.dot = 1,
    this.dotDrop = 0,
  }) : petalColor = rose,
       dotColor = rose;

  static const wine = Color(0xFF5A1F3D);
  static const rose = Color(0xFFF5AFC5);
  static const deepRose = Color(0xFFE07A98);

  final double size;
  final double petal;
  final double dot;
  final double dotDrop;
  final Color petalColor;
  final Color dotColor;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(size),
      painter: _MarkPainter(
        petal: petal,
        dot: dot,
        dotDrop: dotDrop,
        petalColor: petalColor,
        dotColor: dotColor,
      ),
    ),
  );
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({
    required this.petal,
    required this.dot,
    required this.dotDrop,
    required this.petalColor,
    required this.dotColor,
  });

  final double petal;
  final double dot;
  final double dotDrop;
  final Color petalColor;
  final Color dotColor;

  // Geometry from petaly_mark.svg (1024 grid): a lens from (476,204) to
  // (476,836) with arcs of radius 364, turned 20° about (476,520); a dot of
  // radius 54 at (718,274). The group's box is about 491 × 597, centred at
  // (526.5,518.5).
  static const _groupCentre = Offset(526.5, 518.5);
  static const _groupSize = 600.0;
  static const _pivot = Offset(476, 520);
  static const _tilt = 20 * math.pi / 180;
  static const _dotCentre = Offset(718, 274);
  static const _dotR = 54.0;

  static final Path _lens = Path()
    ..moveTo(476, 204)
    ..arcToPoint(const Offset(476, 836), radius: const Radius.circular(364))
    ..arcToPoint(const Offset(476, 204), radius: const Radius.circular(364))
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.shortestSide / _groupSize;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(s);
    canvas.translate(-_groupCentre.dx, -_groupCentre.dy);

    if (petal > 0) {
      canvas.save();
      canvas.translate(_pivot.dx, _pivot.dy);
      canvas.rotate(_tilt);
      canvas.translate(-_pivot.dx, -_pivot.dy);
      // Grow from the base (the lower point), like a petal opening.
      const base = Offset(476, 836);
      canvas.translate(base.dx, base.dy);
      canvas.scale(petal);
      canvas.translate(-base.dx, -base.dy);
      canvas.drawPath(
        _lens,
        Paint()
          ..isAntiAlias = true
          ..color = petalColor.withValues(alpha: petal.clamp(0.0, 1.0)),
      );
      canvas.restore();
    }

    if (dot > 0) {
      canvas.drawCircle(
        _dotCentre.translate(0, -_dotR * 2 * dotDrop),
        _dotR * dot,
        Paint()
          ..isAntiAlias = true
          ..color = dotColor.withValues(alpha: dot.clamp(0.0, 1.0)),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.petal != petal ||
      old.dot != dot ||
      old.dotDrop != dotDrop ||
      old.petalColor != petalColor ||
      old.dotColor != dotColor;
}
