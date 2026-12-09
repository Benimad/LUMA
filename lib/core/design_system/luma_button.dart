import 'package:flutter/cupertino.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/luma_icon.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

enum LumaButtonVariant { primary, secondary, text }

/// The app's button (design/DESIGN.md 11).
///
/// - primary: 58px wine gradient pill, white label, trailing arrow, soft
///   wine shadow (v4, DESIGN.md 13). Disabled = same pill at 35% (stays on brand).
/// - secondary: white pill with a hairline.
/// - text: no fill, iris label. "Skip", "I don't remember".
///
/// [loading] swaps the label for a spinner and keeps the width.
class LumaButton extends StatelessWidget {
  const LumaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = LumaButtonVariant.primary,
    this.icon,
    this.ix,
    this.loading = false,
    this.expand = true,
    this.arrow = true,
  });

  const LumaButton.secondary({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.ix,
    this.loading = false,
    this.expand = true,
    this.arrow = false,
  }) : variant = LumaButtonVariant.secondary;

  const LumaButton.text({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.ix,
    this.loading = false,
    this.expand = false,
  }) : variant = LumaButtonVariant.text,
       arrow = false;

  final String label;
  final VoidCallback? onPressed;
  final LumaButtonVariant variant;
  final IconData? icon;

  /// SVG icon (Iconsax); wins over [icon] while screens move over.
  final Ix? ix;
  final bool loading;

  /// Full width when true; hugs its label when false.
  final bool expand;

  /// Trailing arrow (primary only by default).
  final bool arrow;

  static const height = 58.0;

  bool get _enabled => onPressed != null && !loading;

  @override
  Widget build(BuildContext context) {
    final isText = variant == LumaButtonVariant.text;
    final isPrimary = variant == LumaButtonVariant.primary;
    final fg = switch (variant) {
      LumaButtonVariant.primary => AppColors.onStrongFill,
      LumaButtonVariant.secondary => AppColors.plum,
      LumaButtonVariant.text =>
        onPressed == null ? AppColors.plumSoft : AppColors.iris,
    };
    final style = AppText.label.copyWith(color: fg, fontSize: isText ? 15 : 16);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (ix != null) ...[
          LumaIcon(ix!, size: 20, color: fg),
          const SizedBox(width: 8),
        ] else if (icon != null) ...[
          Icon(icon, size: 20, color: fg),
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
          Icon(PhosphorIconsBold.arrowRight, size: 16, color: fg),
        ],
      ],
    );

    final decoration = switch (variant) {
      LumaButtonVariant.primary => ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8B3A62), Color(0xFF6A2045)],
        ),
        shadows: onPressed == null
            ? const []
            : const [
                BoxShadow(
                  color: Color(0x4D7A2E52),
                  blurRadius: 18,
                  spreadRadius: -6,
                  offset: Offset(0, 10),
                ),
              ],
        shape: const StadiumBorder(side: BorderSide(color: Color(0x33FFFFFF))),
      ),
      LumaButtonVariant.secondary => const ShapeDecoration(
        color: AppColors.surface,
        shape: StadiumBorder(side: BorderSide(color: AppColors.hairline)),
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
