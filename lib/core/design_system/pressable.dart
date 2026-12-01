import 'package:flutter/widgets.dart';

/// iOS-style press feedback for anything tappable: the child shrinks a little
/// and dims while the finger is down. No ink ripple (design/DESIGN.md 6b).
///
/// A null [onPressed] disables the target: no feedback, and screen readers
/// announce it as disabled.
class LumaPressable extends StatefulWidget {
  const LumaPressable({
    super.key,
    required this.child,
    required this.onPressed,
    this.pressedScale = 0.97,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final double pressedScale;

  /// Replaces the child's own semantics label when set.
  final String? semanticLabel;

  @override
  State<LumaPressable> createState() => _LumaPressableState();
}

class _LumaPressableState extends State<LumaPressable> {
  static const _duration = Duration(milliseconds: 120);
  bool _down = false;

  bool get _enabled => widget.onPressed != null;

  void _setDown(bool value) {
    if (_down != value && mounted) setState(() => _down = value);
  }

  @override
  Widget build(BuildContext context) {
    final pressed = _down && _enabled;
    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      excludeSemantics: widget.semanticLabel != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _enabled ? (_) => _setDown(true) : null,
        onTapUp: _enabled ? (_) => _setDown(false) : null,
        onTapCancel: () => _setDown(false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: pressed ? widget.pressedScale : 1,
          duration: _duration,
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: pressed ? 0.85 : 1,
            duration: _duration,
            curve: Curves.easeOut,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
