// Petaly toast (DESIGN.md 27, 27.1): the app's one way to confirm or warn,
// instead of Material snackbars. A compact white capsule that hugs its text
// drops in under the status bar with a small spring, above sheets, with a
// solid icon disc (success / info / error); it leaves after a few seconds,
// on tap, or when swiped up. One at a time.

import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';

enum ToastKind { success, info, error }

/// Shows [message] at the top of the app.
void showLumaToast(
  BuildContext context,
  String message, {
  ToastKind kind = ToastKind.success,
}) => LumaToaster.of(context).show(message, kind: kind);

/// Captures the app overlay now, so a toast can still be shown after an
/// `await` or after the calling sheet has closed.
class LumaToaster {
  LumaToaster._(this._overlay);

  factory LumaToaster.of(BuildContext context) =>
      LumaToaster._(Overlay.maybeOf(context, rootOverlay: true));

  final OverlayState? _overlay;

  static OverlayEntry? _current;

  void show(String message, {ToastKind kind = ToastKind.success}) {
    final overlay = _overlay;
    if (overlay == null || !overlay.mounted) return;
    _remove();
    switch (kind) {
      case ToastKind.error:
        HapticFeedback.mediumImpact();
      case ToastKind.success:
        HapticFeedback.lightImpact();
      case ToastKind.info:
        HapticFeedback.selectionClick();
    }
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Toast(
        message: message,
        kind: kind,
        onGone: () {
          if (_current == entry) _remove();
        },
      ),
    );
    _current = entry;
    overlay.insert(entry);
  }

  static void _remove() {
    final e = _current;
    _current = null;
    if (e != null && e.mounted) e.remove();
  }

  /// Removes the toast on screen, if any.
  static void dismiss() => _remove();
}

class _Toast extends StatefulWidget {
  const _Toast({
    required this.message,
    required this.kind,
    required this.onGone,
  });

  final String message;
  final ToastKind kind;
  final VoidCallback onGone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    reverseDuration: const Duration(milliseconds: 220),
  );
  Timer? _hold;
  bool _leaving = false;

  /// Long enough to read: 2.6 s plus a little per word, at most 6 s.
  Duration get _readTime {
    final words = widget.message.split(RegExp(r'\s+')).length;
    final ms = 2600 + words * 120;
    return Duration(milliseconds: ms > 6000 ? 6000 : ms);
  }

  @override
  void initState() {
    super.initState();
    _c.forward();
    _hold = Timer(_readTime, _leave);
  }

  Future<void> _leave() async {
    if (_leaving || !mounted) return;
    _leaving = true;
    _hold?.cancel();
    await _c.reverse();
    widget.onGone();
  }

  @override
  void dispose() {
    _hold?.cancel();
    _c.dispose();
    super.dispose();
  }

  /// Disc fill and the mark inside it, per kind (DESIGN.md 27.1). Info and
  /// error use a serif "i" / "!" so the disc never holds a second circle.
  ({Color disc, Widget mark}) get _style => switch (widget.kind) {
    ToastKind.success => (
      disc: const Color(0xFFF5AFC5),
      mark: const LumaIcon(Ix.bold('check'), size: 21, color: _ink),
    ),
    ToastKind.info => (disc: const Color(0xFFF8E3EA), mark: _letter('i', _ink)),
    ToastKind.error => (
      disc: AppColors.error,
      mark: _letter('!', Colors.white),
    ),
  };

  static Widget _letter(String t, Color c) => Text(
    t,
    style: AppText.titleSmall.copyWith(
      fontSize: 19,
      height: 1,
      fontWeight: FontWeight.w600,
      color: c,
      decoration: TextDecoration.none,
    ),
  );

  static const _ink = Color(0xFF5A1F3D);

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final still = mq.disableAnimations;
    final enter = CurvedAnimation(
      parent: _c,
      curve: still ? Curves.linear : Curves.easeOutBack,
      reverseCurve: Curves.easeInCubic,
    );
    final fade = CurvedAnimation(
      parent: _c,
      curve: const Interval(0, 0.6, curve: Curves.easeOut),
      reverseCurve: Curves.easeIn,
    );
    final style = _style;
    return Positioned(
      top: mq.padding.top + 6,
      left: 20,
      right: 20,
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: FadeTransition(
            opacity: fade,
            child: AnimatedBuilder(
              animation: enter,
              builder: (_, child) => Transform.translate(
                offset: Offset(0, still ? 0 : (1 - enter.value) * -28),
                child: Transform.scale(
                  scale: still ? 1 : 0.86 + 0.14 * enter.value,
                  alignment: Alignment.topCenter,
                  child: child,
                ),
              ),
              child: GestureDetector(
                onTap: _leave,
                onVerticalDragEnd: (d) {
                  if ((d.primaryVelocity ?? 0) < -100) _leave();
                },
                child: Semantics(
                  liveRegion: true,
                  container: true,
                  label: widget.message,
                  excludeSemantics: true,
                  child: DecoratedBox(
                    decoration: const ShapeDecoration(
                      shape: StadiumBorder(),
                      shadows: [
                        BoxShadow(
                          color: Color(0x1F5A1F3D),
                          blurRadius: 30,
                          offset: Offset(0, 12),
                        ),
                        BoxShadow(
                          color: Color(0x0F5A1F3D),
                          blurRadius: 3,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: ClipPath(
                      clipper: const ShapeBorderClipper(shape: StadiumBorder()),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                        child: Container(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            7,
                            7,
                            18,
                            7,
                          ),
                          decoration: ShapeDecoration(
                            color: Colors.white.withValues(alpha: 0.94),
                            shape: const StadiumBorder(
                              side: BorderSide(
                                color: Color(0x1A5A1F3D),
                                width: 0.5,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: style.disc,
                                ),
                                child: style.mark,
                              ),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  widget.message,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppText.labelSmall.copyWith(
                                    color: _ink,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
