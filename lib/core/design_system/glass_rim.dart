import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The lit rim of Petaly's glass (DESIGN.md 14). Adapted from the team's nodo
/// app (`GlassEdgePainter`): a thin white stroke whose opacity follows the
/// light around the shape — bright at the top-left and bottom-right, almost
/// nothing at the other two corners — so a flat shape reads as a pane of
/// glass catching light. Straight edges are lit evenly; corners sweep from one
/// edge's light to the next.
class GlassRimPainter extends CustomPainter {
  const GlassRimPainter({
    this.radius,
    this.width = 1,
    this.opacity = 1,
    this.alphas = lightTheme,
  });

  /// Corner radius; null for a full circle or capsule.
  final double? radius;
  final double width;

  /// Scales the whole stroke.
  final double opacity;

  /// Stroke opacity at the normal's angle, every 45° clockwise from the
  /// right (SweepGradient convention), with the right repeated last.
  final List<double> alphas;

  /// nodo's dark-theme light, lifted for Petaly's blush backdrop where a faint
  /// white rim would vanish.
  static const lightTheme = [
    0.55, 0.80, 0.55, 0.10, 0.60, 0.95, 0.60, 0.10, 0.55, //
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final inner = (Offset.zero & size).deflate(width / 2);
    final r = radius == null
        ? inner.shortestSide / 2
        : (radius! - width / 2).clamp(0.0, inner.shortestSide / 2);
    Color light(double a) =>
        const Color(0xFFFFFFFF).withValues(alpha: (a * opacity).clamp(0, 1));
    Paint stroke() => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..isAntiAlias = true;
    final steps = alphas.length - 1;
    double alphaAt(double turn) {
      final i = (turn * steps).floor().clamp(0, steps - 1);
      final t = turn * steps - i;
      return alphas[i] + (alphas[i + 1] - alphas[i]) * t;
    }

    void edge(Offset from, Offset to, double turn) {
      if ((from - to).distance < 0.5) return;
      canvas.drawLine(from, to, stroke()..color = light(alphaAt(turn)));
    }

    final left = inner.left + r;
    final right = inner.right - r;
    final top = inner.top + r;
    final bottom = inner.bottom - r;
    edge(Offset(inner.right, top), Offset(inner.right, bottom), 0);
    edge(Offset(right, inner.bottom), Offset(left, inner.bottom), 0.25);
    edge(Offset(inner.left, bottom), Offset(inner.left, top), 0.5);
    edge(Offset(left, inner.top), Offset(right, inner.top), 0.75);
    if (r == 0) return;

    final sweep = SweepGradient(
      stops: [for (var i = 0; i <= steps; i++) i / steps],
      colors: [for (final a in alphas) light(a)],
    );
    for (final (center, start) in [
      (Offset(right, bottom), 0.0),
      (Offset(left, bottom), math.pi / 2),
      (Offset(left, top), math.pi),
      (Offset(right, top), math.pi * 3 / 2),
    ]) {
      final circle = Rect.fromCircle(center: center, radius: r);
      canvas.drawArc(
        circle,
        start,
        math.pi / 2,
        false,
        stroke()..shader = sweep.createShader(circle),
      );
    }
  }

  @override
  bool shouldRepaint(GlassRimPainter old) =>
      old.radius != radius ||
      old.width != width ||
      old.opacity != opacity ||
      old.alphas != alphas;
}
