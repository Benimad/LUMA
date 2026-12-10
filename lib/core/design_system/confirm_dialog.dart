// Petaly confirm dialog (DESIGN.md 50): the one way to ask "are you sure?".
// A frosted card pops in at the centre over a blurred, wine-tinted page.
// For a destructive action the safe choice (Cancel) is the big pink pill and
// the action is a red text button under it, so a quick tap never erases data.

import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/luma_button.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

/// Asks [title] / [body]. Returns true only when [action] is tapped; Cancel,
/// a tap outside the card or the back gesture all return false.
Future<bool> showLumaConfirm({
  required BuildContext context,
  required String title,
  required String body,
  required String action,
  required String cancel,
  bool destructive = false,
  Ix? icon,
}) async {
  if (destructive) HapticFeedback.mediumImpact();
  final ok = await showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: cancel,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (c, _, _) => _ConfirmCard(
      title: title,
      body: body,
      action: action,
      cancel: cancel,
      destructive: destructive,
      icon: icon ?? (destructive ? Ix.bold('trash') : null),
    ),
    transitionBuilder: (c, a, _, child) {
      final still = MediaQuery.of(c).disableAnimations;
      final fade = CurvedAnimation(
        parent: a,
        curve: const Interval(0, 0.55, curve: Curves.easeOut),
        reverseCurve: Curves.easeIn,
      );
      final pop = CurvedAnimation(
        parent: a,
        curve: still ? Curves.linear : Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return Stack(
        fit: StackFit.expand,
        children: [
          // Blurred, tinted page behind the card.
          AnimatedBuilder(
            animation: fade,
            builder: (_, _) => BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 8 * fade.value,
                sigmaY: 8 * fade.value,
              ),
              child: ColoredBox(
                color: const Color(0xFF3A1428)
                    .withValues(alpha: 0.28 * fade.value),
              ),
            ),
          ),
          FadeTransition(
            opacity: fade,
            child: ScaleTransition(
              scale: Tween(begin: still ? 1.0 : 0.88, end: 1.0).animate(pop),
              child: child,
            ),
          ),
        ],
      );
    },
  );
  return ok == true;
}

class _ConfirmCard extends StatelessWidget {
  const _ConfirmCard({
    required this.title,
    required this.body,
    required this.action,
    required this.cancel,
    required this.destructive,
    this.icon,
  });

  final String title;
  final String body;
  final String action;
  final String cancel;
  final bool destructive;
  final Ix? icon;

  static const _ink = Color(0xFF5A1F3D);

  @override
  Widget build(BuildContext context) {
    void close(bool v) {
      if (v && destructive) HapticFeedback.heavyImpact();
      Navigator.of(context).pop(v);
    }

    final accent = destructive ? AppColors.error : _ink;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Material(
            type: MaterialType.transparency,
            child: Semantics(
              scopesRoute: true,
              namesRoute: true,
              explicitChildNodes: true,
              label: title,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x335A1F3D),
                      blurRadius: 50,
                      offset: Offset(0, 24),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(34),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 26, 24, 10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(34),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.95),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            _IconPop(icon: icon!, color: accent),
                            const SizedBox(height: 14),
                          ],
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: AppText.hero.copyWith(
                              fontSize: 26,
                              height: 1.15,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            body,
                            textAlign: TextAlign.center,
                            style: AppText.body.copyWith(
                              color: AppColors.plumMuted,
                            ),
                          ),
                          const SizedBox(height: 22),
                          if (destructive) ...[
                            LumaButton(
                              label: cancel,
                              onPressed: () => close(false),
                            ),
                            const SizedBox(height: 2),
                            _TextAction(
                              label: action,
                              color: AppColors.error,
                              onTap: () => close(true),
                            ),
                          ] else ...[
                            LumaButton(
                              label: action,
                              onPressed: () => close(true),
                            ),
                            const SizedBox(height: 2),
                            _TextAction(
                              label: cancel,
                              color: _ink,
                              onTap: () => close(false),
                            ),
                          ],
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
    );
  }
}

/// The icon disc springs in a beat after the card.
class _IconPop extends StatelessWidget {
  const _IconPop({required this.icon, required this.color});

  final Ix icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: still ? 1 : 0, end: 1),
      duration: const Duration(milliseconds: 520),
      curve: const Interval(0.3, 1, curve: Curves.elasticOut),
      builder: (_, v, child) => Transform.scale(scale: v, child: child),
      child: Container(
        width: 58,
        height: 58,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.12),
        ),
        child: LumaIcon(icon, size: 28, color: color),
      ),
    );
  }
}

class _TextAction extends StatelessWidget {
  const _TextAction({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    excludeSemantics: true,
    child: LumaPressable(
      pressedScale: 0.96,
      onPressed: onTap,
      child: Container(
        height: 54,
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppText.button.copyWith(color: color),
        ),
      ),
    ),
  );
}
