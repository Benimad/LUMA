import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

/// "Nice to meet you, {name}" on the aurora (DESIGN.md 11). Moves on by
/// itself after [hold]; a tap moves on at once.
class GreetStep extends StatefulWidget {
  const GreetStep({super.key, required this.name, required this.onDone});

  final String name;
  final VoidCallback onDone;

  static const hold = Duration(milliseconds: 1600);

  @override
  State<GreetStep> createState() => _GreetStepState();
}

class _GreetStepState extends State<GreetStep> {
  Timer? _timer;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(GreetStep.hold, _finish);
  }

  void _finish() {
    if (_done || !mounted) return;
    _done = true;
    _timer?.cancel();
    widget.onDone();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _finish,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const AuroraBackground(),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const StaggerIn(child: LumaMark(size: 72)),
                  const SizedBox(height: AppSpacing.xl),
                  StaggerIn(
                    index: 2,
                    child: Semantics(
                      liveRegion: true,
                      child: Text(
                        'Nice to meet you,\n${widget.name.trim()}',
                        style: AppText.hero.copyWith(fontSize: 34),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
