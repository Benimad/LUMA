// Petaly toast (DESIGN.md 27): the app's one way to confirm or warn, instead
// of Material snackbars. A frosted pill drops in under the status bar,
// above sheets, with a coloured icon (success / info / error); it leaves
// after a few seconds, on tap, or when swiped up. One at a time.

import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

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
    duration: const Duration(milliseconds: 340),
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

  ({IconData icon, Color color}) get _style => switch (widget.kind) {
    ToastKind.success => (
      icon: PhosphorIconsFill.checkCircle,
      color: AppColors.success,
    ),
    ToastKind.info => (icon: PhosphorIconsFill.info, color: AppColors.primary),
    ToastKind.error => (
      icon: PhosphorIconsFill.warningCircle,
      color: AppColors.error,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final still = mq.disableAnimations;
    final curve = CurvedAnimation(
      parent: _c,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final style = _style;
    return Positioned(
      top: mq.padding.top + 8,
      left: 16,
      right: 16,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: FadeTransition(
            opacity: curve,
            child: SlideTransition(
              position: Tween(
                begin: Offset(0, still ? 0 : -0.6),
                end: Offset.zero,
              ).animate(curve),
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
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          12,
                          12,
                          16,
                          12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x267A2E52),
                              blurRadius: 24,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: style.color.withValues(alpha: 0.12),
                              ),
                              child: Icon(
                                style.icon,
                                size: 18,
                                color: style.color,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                widget.message,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.label.copyWith(
                                  color: const Color(0xFF5A1F3D),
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
    );
  }
}
