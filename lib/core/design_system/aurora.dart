import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

enum AuroraStrength {
  /// Welcome, greeting and the Ready reveal: the whole screen glows.
  full,

  /// Question pages: a soft glow at the top that fades into cream.
  top,
}

/// Soft pastel "aurora" with a fine paper grain (design/DESIGN.md 11).
/// With [drift] on, the blobs move slowly for two rounds, then hold still.
class AuroraBackground extends StatefulWidget {
  const AuroraBackground({
    super.key,
    this.strength = AuroraStrength.full,
    this.drift = false,
  });

  final AuroraStrength strength;
  final bool drift;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.drift &&
        !MediaQuery.disableAnimationsOf(context) &&
        !_c.isAnimating &&
        !_c.isCompleted) {
      _c.repeat(count: 2);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => CustomPaint(
          painter: _AuroraPainter(t: _c.value, strength: widget.strength),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter({required this.t, required this.strength});

  final double t;
  final AuroraStrength strength;

  // (colour, centre x, centre y, radius as share of width, alpha)
  static const _blobs = [
    (Color(0xFFF5B8B5), 0.92, 0.04, 0.95, 0.75), // blush, top right
    (Color(0xFFD9C6E3), 0.05, 0.22, 0.85, 0.70), // lilac, left
    (Color(0xFFF6C9A0), 0.70, 0.40, 0.70, 0.45), // apricot
    (Color(0xFFB4485F), 0.98, 0.30, 0.45, 0.16), // a breath of berry
  ];

  static List<Offset>? _grain;

  static List<Offset> _grainPoints() {
    final r = math.Random(7);
    return List.generate(2600, (_) => Offset(r.nextDouble(), r.nextDouble()));
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = AppColors.cream);
    final w = size.width;
    final h = strength == AuroraStrength.top ? size.width * 1.1 : size.height;

    for (var i = 0; i < _blobs.length; i++) {
      final (color, x, y, radius, alpha) = _blobs[i];
      final phase = t * 2 * math.pi + i * 1.7;
      final c = Offset(
        (x + 0.04 * math.sin(phase)) * w,
        (y + 0.03 * math.cos(phase)) * h,
      );
      final r = radius * w;
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = ui.Gradient.radial(c, r, [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ]),
      );
    }

    if (strength == AuroraStrength.top) {
      // Fade the glow into cream so question content sits on calm paper.
      canvas.drawRect(
        rect,
        Paint()
          ..shader = ui.Gradient.linear(
            Offset.zero,
            Offset(0, size.width * 0.9),
            [AppColors.cream.withValues(alpha: 0), AppColors.cream],
          ),
      );
    }

    // Paper grain: tiny plum specks, 3% strong.
    final pts = (_grain ??= _grainPoints())
        .map((p) => Offset(p.dx * size.width, p.dy * size.height))
        .toList();
    canvas.drawPoints(
      ui.PointMode.points,
      pts,
      Paint()
        ..color = AppColors.plum.withValues(alpha: 0.06)
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_AuroraPainter old) =>
      old.t != t || old.strength != strength;
}
