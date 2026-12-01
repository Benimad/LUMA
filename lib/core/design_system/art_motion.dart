import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Idle motion for an illustration after it pops in (DESIGN.md 13).
enum ArtMotion {
  /// Bobs gently up and down.
  float,

  /// Rings like a bell: a few decaying swings, then floats.
  swing,

  /// Breathes: a soft scale pulse.
  pulse,

  /// Pops in, then stays still.
  none,
}

/// Pops [child] in (scale + fade, easeOutBack), then plays a short idle
/// [motion] for a few rounds and rests. Static with reduce motion on.
/// Every loop ends on its own (LESSONS.md: no endless decorative motion).
class AnimatedArt extends StatefulWidget {
  const AnimatedArt({
    super.key,
    required this.child,
    this.motion = ArtMotion.float,
    this.delay = Duration.zero,
    this.rounds = 3,
  });

  final Widget child;
  final ArtMotion motion;
  final Duration delay;
  final int rounds;

  @override
  State<AnimatedArt> createState() => _AnimatedArtState();
}

class _AnimatedArtState extends State<AnimatedArt>
    with TickerProviderStateMixin {
  late final AnimationController _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
  );
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );
  bool _started = false;
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _still = MediaQuery.disableAnimationsOf(context);
    if (_still) {
      _enter.value = 1;
      return;
    }
    Future<void>.delayed(widget.delay, () {
      if (!mounted) return;
      _enter.forward().then((_) {
        if (mounted && widget.motion != ArtMotion.none) {
          _idle.repeat(count: widget.rounds);
        }
      });
    });
  }

  @override
  void dispose() {
    _enter.dispose();
    _idle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_still) return widget.child;
    return AnimatedBuilder(
      animation: Listenable.merge([_enter, _idle]),
      child: widget.child,
      builder: (context, child) {
        final e = Curves.easeOutBack.transform(_enter.value);
        final t = _idle.value * 2 * math.pi;
        var dy = 0.0;
        var angle = 0.0;
        var scale = 0.82 + 0.18 * e;
        switch (widget.motion) {
          case ArtMotion.float:
            dy = math.sin(t) * 6;
          case ArtMotion.swing:
            // First third of each round: a decaying ring; then a soft bob.
            final p = _idle.value;
            angle = p < 0.35
                ? math.sin(p / 0.35 * 4 * math.pi) * 0.16 * (1 - p / 0.35)
                : 0;
            dy = math.sin(t) * 3;
          case ArtMotion.pulse:
            scale *= 1 + 0.035 * math.sin(t);
          case ArtMotion.none:
        }
        return Opacity(
          opacity: _enter.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, dy),
            child: Transform.rotate(
              angle: angle,
              alignment: const Alignment(0, -0.8), // hinge near the top
              child: Transform.scale(scale: scale, child: child),
            ),
          ),
        );
      },
    );
  }
}

/// Drops [child] in from above with a bounce, after [delay].
class DropIn extends StatefulWidget {
  const DropIn({
    super.key,
    required this.child,
    this.delay = const Duration(milliseconds: 420),
  });

  final Widget child;
  final Duration delay;

  @override
  State<DropIn> createState() => _DropInState();
}

class _DropInState extends State<DropIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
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
      Future<void>.delayed(widget.delay, () {
        if (mounted) _c.forward();
      });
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
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final b = Curves.bounceOut.transform(_c.value);
        return Opacity(
          opacity: (_c.value * 3).clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, -36 * (1 - b)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Sways [child] from its base, like a flower in a breeze, for [rounds].
class Sway extends StatefulWidget {
  const Sway({
    super.key,
    required this.child,
    this.phase = 0,
    this.rounds = 2,
    this.angle = 0.07,
  });

  final Widget child;
  final double phase;
  final int rounds;
  final double angle;

  @override
  State<Sway> createState() => _SwayState();
}

class _SwayState extends State<Sway> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    if (!_still && !_c.isAnimating && !_c.isCompleted) {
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
      builder: (context, child) => Transform.rotate(
        angle: math.sin((_c.value + widget.phase) * 2 * math.pi) * widget.angle,
        alignment: Alignment.bottomCenter,
        child: child,
      ),
    );
  }
}

/// A one-shot burst of small petals flying out from the centre, for the
/// "You're all set!" moment. Draws nothing once finished.
class PetalBurst extends StatefulWidget {
  const PetalBurst({
    super.key,
    required this.petal,
    this.count = 10,
    this.radius = 120,
  });

  /// The widget used for each petal (e.g. a small emoji).
  final Widget petal;
  final int count;
  final double radius;

  @override
  State<PetalBurst> createState() => _PetalBurstState();
}

class _PetalBurstState extends State<PetalBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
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
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          if (_c.isCompleted) return const SizedBox.shrink();
          final p = Curves.easeOutCubic.transform(_c.value);
          final fade = 1 - Curves.easeIn.transform(_c.value);
          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              for (var i = 0; i < widget.count; i++)
                Builder(
                  builder: (context) {
                    final a = 2 * math.pi * i / widget.count + 0.3;
                    final r = widget.radius * (0.55 + 0.45 * ((i % 3) / 2));
                    return Transform.translate(
                      offset: Offset(
                        math.cos(a) * r * p,
                        math.sin(a) * r * p + 30 * p * p,
                      ),
                      child: Transform.rotate(
                        angle: a + p * 3,
                        child: Opacity(
                          opacity: fade.clamp(0.0, 1.0),
                          child: widget.petal,
                        ),
                      ),
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
