import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/flower_decor.dart';

/// The onboarding backdrop (DESIGN.md 13): a blush gradient with large,
/// soft organic shapes, like petals seen through paper. Static, cached.
///
/// With [flowers], the pink corner branches (DESIGN.md 49) sit on top of the
/// wash, once their files exist (see FlowerCorners).
class BlushBackground extends StatelessWidget {
  const BlushBackground({super.key, this.flowers = true});

  final bool flowers;

  @override
  Widget build(BuildContext context) {
    const wash = RepaintBoundary(
      child: CustomPaint(painter: _BlushPainter(), child: SizedBox.expand()),
    );
    if (!flowers) return wash;
    return const Stack(
      fit: StackFit.expand,
      children: [
        wash,
        RepaintBoundary(child: FlowerCorners()),
      ],
    );
  }
}

class _BlushPainter extends CustomPainter {
  const _BlushPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(0, h),
          const [Color(0xFFFBDDE7), Color(0xFFFCEAF0), Color(0xFFFFF6F8)],
          const [0, 0.45, 1],
        ),
    );

    // Big rose blob, top right.
    canvas.drawCircle(
      Offset(w * 0.95, h * 0.05),
      w * 0.75,
      Paint()
        ..shader = ui.Gradient.radial(
          Offset(w * 0.95, h * 0.05),
          w * 0.75,
          const [Color(0x66F5A9C1), Color(0x00F5A9C1)],
        ),
    );

    // Soft white "petal" waves, lower left and middle right.
    final white = Paint()..color = const Color(0x52FFFFFF);
    final lower = Path()
      ..moveTo(0, h * 0.58)
      ..cubicTo(w * 0.25, h * 0.50, w * 0.45, h * 0.70, w * 0.70, h * 0.66)
      ..cubicTo(w * 0.88, h * 0.63, w, h * 0.72, w, h * 0.80)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(lower, white);

    final side = Path()
      ..moveTo(w, h * 0.22)
      ..cubicTo(w * 0.80, h * 0.24, w * 0.74, h * 0.38, w * 0.86, h * 0.46)
      ..cubicTo(w * 0.93, h * 0.51, w, h * 0.50, w, h * 0.50)
      ..close();
    canvas.drawPath(side, Paint()..color = const Color(0x40FFFFFF));

    final left = Path()
      ..moveTo(0, h * 0.10)
      ..cubicTo(w * 0.18, h * 0.14, w * 0.20, h * 0.30, 0, h * 0.36)
      ..close();
    canvas.drawPath(left, Paint()..color = const Color(0x33F7B7CB));
  }

  @override
  bool shouldRepaint(_BlushPainter old) => false;
}
