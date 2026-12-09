import 'package:flutter/cupertino.dart';

import 'package:cycle_app/core/design_system/luma_icon.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

enum LumaButtonVariant { primary, secondary, text }

/// The app's button (design/DESIGN.md 11).
///
/// - primary: 56px flat wine pill, white label, barely-there shadow (v5,
///   DESIGN.md 47). Disabled = same pill at 35% (stays on brand). [arrow]
///   adds a trailing arrow where it helps (off by default).
/// - secondary: soft blush-grey pill, no border.
/// - text: no fill, wine label. "Skip", "I don't remember".
///
/// [loading] swaps the label for a spinner and keeps the width.
class LumaButton extends StatelessWidget {
  const LumaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = LumaButtonVariant.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.arrow = false,
  });

  const LumaButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = true,
    this.arrow = false,
  }) : variant = LumaButtonVariant.secondary;

  const LumaButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.expand = false,
  }) : variant = LumaButtonVariant.text,
       arrow = false;

  final String label;
  final VoidCallback? onPressed;
  final LumaButtonVariant variant;
  final Ix? icon;
  final bool loading;

  /// Full width when true; hugs its label when false.
  final bool expand;

  /// Trailing arrow (primary only by default).
  final bool arrow;

  static const height = 56.0;

  bool get _enabled => onPressed != null && !loading;

  @override
  Widget build(BuildContext context) {
    final isText = variant == LumaButtonVariant.text;
    final isPrimary = variant == LumaButtonVariant.primary;
    final fg = switch (variant) {
      LumaButtonVariant.primary => AppColors.onStrongFill,
      LumaButtonVariant.secondary => AppColors.plum,
      LumaButtonVariant.text =>
        onPressed == null ? AppColors.plumSoft : AppColors.primary,
    };
    final style = AppText.label.copyWith(color: fg, fontSize: isText ? 15 : 16);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          LumaIcon(icon!, size: 20, color: fg),
          const SizedBox(width: AppSpacing.sm),
        ],
        Flexible(
          child: Text(
            label,
            style: style,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (arrow) ...[
          const SizedBox(width: AppSpacing.sm),
          LumaIcon(Ix.arrowRight, size: 16, color: fg),
        ],
      ],
    );

    final decoration = switch (variant) {
      // v5 (DESIGN.md 47): flat wine pill, barely-there shadow.
      LumaButtonVariant.primary => ShapeDecoration(
        color: AppColors.primary,
        shadows: onPressed == null
            ? const []
            : const [
                BoxShadow(
                  color: Color(0x297A2E52),
                  blurRadius: 16,
                  spreadRadius: -6,
                  offset: Offset(0, 6),
                ),
              ],
        shape: const StadiumBorder(),
      ),
      LumaButtonVariant.secondary => const ShapeDecoration(
        color: AppColors.tile,
        shape: StadiumBorder(),
      ),
      LumaButtonVariant.text => const ShapeDecoration(shape: StadiumBorder()),
    };

    Widget button = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: isText ? 44 : height,
        minWidth: expand ? double.infinity : 0,
      ),
      child: DecoratedBox(
        decoration: decoration,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isText ? AppSpacing.md : AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          child: Center(
            widthFactor: expand ? null : 1,
            heightFactor: 1,
            child: loading
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      // Invisible label keeps the button's width.
                      Opacity(opacity: 0, child: content),
                      CupertinoActivityIndicator(color: fg, radius: 9),
                    ],
                  )
                : content,
          ),
        ),
      ),
    );

    if (onPressed == null && !isText) {
      button = Opacity(opacity: isPrimary ? 0.35 : 0.5, child: button);
    }

    return LumaPressable(
      onPressed: _enabled ? onPressed : null,
      semanticLabel: label,
      child: button,
    );
  }
}
