import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Motion tokens for flows (onboarding). Data screens stay still
/// (design/DESIGN.md 6b).
abstract final class LumaMotion {
  static const enter = Duration(milliseconds: 420);
  static const stagger = Duration(milliseconds: 70);
  static const page = Duration(milliseconds: 380);
  static const select = Duration(milliseconds: 180);
}

/// Fades and rises its child into place, [index] steps after the first.
/// Replays when its key changes (use the step as key). Static with reduce
/// motion on.
class StaggerIn extends StatefulWidget {
  const StaggerIn({super.key, required this.child, this.index = 0});

  final Widget child;
  final int index;

  @override
  State<StaggerIn> createState() => _StaggerInState();
}

class _StaggerInState extends State<StaggerIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: LumaMotion.enter + LumaMotion.stagger * widget.index,
  );
  late final Animation<double> _t = CurvedAnimation(
    parent: _c,
    curve: Interval(
      (LumaMotion.stagger * widget.index).inMilliseconds /
          _c.duration!.inMilliseconds,
      1,
      curve: Curves.easeOutCubic,
    ),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _t.value,
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - _t.value)),
          child: child,
        ),
      ),
    );
  }
}

/// A slow, gentle float (up and down a few pixels), for decorative chips
/// around an illustration. Stops after [rounds]. Still with reduce motion on.
class GentleFloat extends StatefulWidget {
  const GentleFloat({
    super.key,
    required this.child,
    this.amplitude = 5,
    this.period = const Duration(milliseconds: 3600),
    this.phase = 0,
    this.rounds = 3,
  });

  final Widget child;
  final double amplitude;
  final Duration period;
  final int rounds;

  /// 0..1, offsets this float from its siblings.
  final double phase;

  @override
  State<GentleFloat> createState() => _GentleFloatState();
}

class _GentleFloatState extends State<GentleFloat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: widget.period,
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    if (_still) {
      _c.stop();
    } else if (!_c.isAnimating && !_c.isCompleted) {
      // A few slow rounds, then rest. The only endless loop in the app is
      // the AI "thinking" dots (DESIGN.md 5).
      _c.repeat(count: widget.rounds);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_still) return widget.child;
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final y =
            math.sin((_c.value + widget.phase) * 2 * math.pi) *
            widget.amplitude;
        return Transform.translate(offset: Offset(0, y), child: child);
      },
    );
  }
}
