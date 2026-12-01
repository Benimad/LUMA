import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/petal_geometry.dart';

/// One day of the ring.
@immutable
class RingPetal {
  const RingPetal({
    required this.fill,
    this.future = false,
    this.predicted = false,
    this.logged = false,
  });

  final Color fill;

  /// Future days are drawn faint: an estimate never looks certain.
  final bool future;

  /// Predicted period: dashed rosehip outline.
  final bool predicted;

  /// A log exists for this day: small dot at the inner tip.
  final bool logged;

  /// One petal per day of the current cycle, from the engine's estimates.
  /// Empty when there is no period start yet.
  static List<RingPetal> fromEngine(
    CycleEngine engine,
    DateTime today, {
    bool Function(DateTime day)? isLogged,
  }) {
    final start = engine.lastStart;
    if (start == null) return const [];
    final length = engine.avgCycle.clamp(21, 45);
    final ovulationDay = engine.avgCycle - CycleEngine.lutealLength + 1;
    return [
      for (var i = 0; i < length; i++)
        _petal(engine, addDays(start, i), i + 1, ovulationDay, today, isLogged),
    ];
  }

  static RingPetal _petal(
    CycleEngine engine,
    DateTime day,
    int cycleDay,
    int ovulationDay,
    DateTime today,
    bool Function(DateTime)? isLogged,
  ) {
    final future = diffDays(day, today) > 0;
    final type = engine.typeOf(day);
    final fill = switch (type) {
      DayType.period => AppColors.phaseMenstruation,
      DayType.predictedPeriod => AppColors.phasePredicted,
      DayType.ovulation => AppColors.phaseOvulation,
      DayType.fertile => AppColors.phaseFertile,
      DayType.none =>
        cycleDay < ovulationDay
            ? AppColors.phaseFollicular
            : AppColors.phaseLuteal,
    };
    return RingPetal(
      fill: fill,
      future: future,
      predicted: type == DayType.predictedPeriod,
      logged: isLogged?.call(day) ?? false,
    );
  }

  /// A made-up 28-day cycle on day 12, for the welcome screen.
  static List<RingPetal> sample() {
    final today = dateOnly(DateTime.now());
    final engine = CycleEngine(
      starts: [addDays(today, -11)],
      cycleLength: 28,
      periodLength: 5,
    );
    return fromEngine(engine, today);
  }
}

/// The cycle drawn as a ring of petals, one per day, day 1 at 12 o'clock
/// (design/DESIGN.md section 6). Blooms once when first shown: past petals
/// open clockwise, then today's petal reaches out with a light haptic.
class PetalRing extends StatefulWidget {
  const PetalRing({
    super.key,
    required this.petals,
    required this.todayIndex,
    this.size = 280,
    this.center,
    this.bloom = true,
    this.haptic = true,
  });

  final List<RingPetal> petals;

  /// 0-based index of today in [petals], or null (late period / no data).
  final int? todayIndex;
  final double size;
  final Widget? center;
  final bool bloom;
  final bool haptic;

  @override
  State<PetalRing> createState() => _PetalRingState();
}

class _PetalRingState extends State<PetalRing>
    with SingleTickerProviderStateMixin {
  static const _grow = 240; // ms per petal
  static const _todayMs = 220;
  static const _cap = 900;

  late int _staggerMs;
  late int _pastCount;
  late final AnimationController _c;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _pastCount = widget.todayIndex == null
        ? widget.petals.length
        : widget.todayIndex! + 1;
    _staggerMs = _pastCount <= 1
        ? 0
        : math.min(18, (_cap - _grow) ~/ _pastCount);
    _c = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: _pastCount * _staggerMs + _grow + _todayMs,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!widget.bloom || MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      if (widget.bloom) _buzz();
    } else {
      _c.forward().then((_) => _buzz());
    }
  }

  void _buzz() {
    if (widget.haptic && mounted && widget.todayIndex != null) {
      HapticFeedback.lightImpact();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  double _petalGrow(int i) {
    final future = widget.todayIndex != null && i > widget.todayIndex!;
    if (future) return 1; // future petals appear at once, faint
    final totalMs = _c.duration!.inMilliseconds;
    final ms = _c.value * totalMs;
    final t = ((ms - i * _staggerMs) / _grow).clamp(0.0, 1.0);
    return Curves.easeOutCubic.transform(t);
  }

  double _todayReach() {
    final totalMs = _c.duration!.inMilliseconds;
    final ms = _c.value * totalMs;
    final start = totalMs - _todayMs;
    final t = ((ms - start) / _todayMs).clamp(0.0, 1.0);
    return Curves.easeOutBack.transform(t);
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // White disc keeps the pastel wash from muddying the petals.
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.hairline),
            ),
          ),
          ExcludeSemantics(
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, _) => CustomPaint(
                size: Size.square(size * 0.94),
                painter: _RingPainter(
                  petals: widget.petals,
                  todayIndex: widget.todayIndex,
                  grow: [
                    for (var i = 0; i < widget.petals.length; i++)
                      _petalGrow(i),
                  ],
                  todayReach: _todayReach(),
                ),
              ),
            ),
          ),
          if (widget.center != null)
            SizedBox(width: size * 0.5, child: widget.center),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.petals,
    required this.todayIndex,
    required this.grow,
    required this.todayReach,
  });

  final List<RingPetal> petals;
  final int? todayIndex;
  final List<double> grow;
  final double todayReach;

  @override
  void paint(Canvas canvas, Size size) {
    final n = petals.length;
    if (n == 0) return;
    final r = size.shortestSide / 2;
    final centre = size.center(Offset.zero);
    final inner = r * 0.58;
    final outer = r * 0.92;
    final mid = (inner + outer) / 2;
    final halfWidth = mid * math.sin(math.pi / n) - 1; // ~2px gap
    final ratio = halfWidth / (outer - inner);

    for (var i = 0; i < n; i++) {
      final g = grow[i];
      if (g <= 0) continue;
      final p = petals[i];
      final isToday = i == todayIndex;
      final end = isToday ? outer + (r - outer) * todayReach : outer;
      final path = petalPath(
        inner,
        end,
        widthRatio: ratio * (outer - inner) / (end - inner),
      );

      canvas.save();
      canvas.translate(centre.dx, centre.dy);
      canvas.rotate(-math.pi / 2 + 2 * math.pi * i / n);
      canvas.translate(inner, 0);
      canvas.scale(g);
      canvas.translate(-inner, 0);

      final alpha = p.future ? 0.4 : 1.0;
      canvas.drawPath(
        path,
        Paint()..color = p.fill.withValues(alpha: alpha * g.clamp(0.0, 1.0)),
      );
      if (p.predicted) {
        canvas.drawPath(
          dashPath(path),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2
            ..color = AppColors.phaseMenstruation.withValues(alpha: 0.8),
        );
      }
      if (isToday) {
        canvas.drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = AppColors.plum.withValues(alpha: todayReach.clamp(0, 1)),
        );
      }
      if (p.logged) {
        canvas.drawCircle(
          Offset(inner + 5, 0),
          1.6,
          Paint()..color = AppColors.plum,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) => true;
}
