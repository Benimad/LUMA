import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/petal_geometry.dart';

/// The Petaly mark: six pressed-paper petals around a small open centre, with
/// one lavender petal lifted. Drawn in code so it stays sharp at any size and
/// can bloom (design/DESIGN.md 8.0).
///
/// [petals] holds one grow value per petal (0 = hidden, 1 = full; values a
/// little above 1 are fine for an overshoot). [lift] raises the lavender
/// petal (0 to 1). The defaults draw the finished mark.
class LumaMark extends StatelessWidget {
  const LumaMark({
    super.key,
    this.size = 112,
    this.petals = const [1, 1, 1, 1, 1, 1],
    this.lift = 1,
  });

  static const petalCount = 6;

  final double size;
  final List<double> petals;
  final double lift;

  @override
  Widget build(BuildContext context) {
    assert(petals.length == petalCount, 'LumaMark needs $petalCount values');
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _MarkPainter(petals: petals, lift: lift),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.petals, required this.lift});

  final List<double> petals;
  final double lift;

  // Illustration colours, private to the mark (DESIGN.md 8.0). Clockwise
  // from the upper left; index 1 is the lifted lavender petal.
  static const _colors = [
    Color(0xFFF7C3B6), // peach
    Color(0xFFB89AD6), // lavender (lifted)
    Color(0xFFF0A097), // coral
    Color(0xFFF6BDB4), // light blush
    Color(0xFFE07F84), // deep rose
    Color(0xFFEE9B93), // coral
  ];
  static const _lifted = 1;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2;
    final centre = size.center(Offset.zero);
    final tip = r * 0.07; // small open centre
    final petal = petalPath(tip, r * 0.96);

    // Paint the lifted petal last so its shadow falls on its neighbours.
    final order = [
      for (var i = 0; i < LumaMark.petalCount; i++)
        if (i != _lifted) i,
      _lifted,
    ];

    for (final i in order) {
      final grow = petals[i];
      if (grow <= 0) continue;
      final angle = (-120 + 60.0 * i) * math.pi / 180;
      final isLifted = i == _lifted;

      canvas.save();
      canvas.translate(centre.dx, centre.dy);
      canvas.rotate(angle);
      if (isLifted) canvas.translate(r * 0.05 * lift, 0);
      // Grow from the petal's own tip, like a petal opening.
      canvas.translate(tip, 0);
      canvas.scale(grow);
      canvas.translate(-tip, 0);

      if (isLifted && lift > 0) {
        canvas.drawShadow(
          petal,
          AppColors.plum.withValues(alpha: 0.22 * lift),
          2 * lift,
          false,
        );
      }

      final alpha = grow.clamp(0.0, 1.0);
      canvas.drawPath(
        petal,
        Paint()..color = _colors[i].withValues(alpha: alpha),
      );
      // A faint vein, the pressed-flower detail.
      canvas.drawLine(
        Offset(tip + r * 0.14, 0),
        Offset(r * 0.78, 0),
        Paint()
          ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.35 * alpha)
          ..strokeWidth = math.max(1, r * 0.012)
          ..strokeCap = StrokeCap.round,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.lift != lift || !_sameList(old.petals, petals);

  static bool _sameList(List<double> x, List<double> y) {
    for (var i = 0; i < x.length; i++) {
      if (x[i] != y[i]) return false;
    }
    return true;
  }
}
