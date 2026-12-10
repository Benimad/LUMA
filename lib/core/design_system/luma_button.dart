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
      LumaButtonVariant.primary => LumaGloss.ink,
      LumaButtonVariant.secondary => LumaGloss.ink,
      LumaButtonVariant.text =>
        onPressed == null ? AppColors.plumSoft : AppColors.primary,
    };
    // Newsreader like the dates and titles (DESIGN.md 49.3).
    final style = (isText ? AppText.chip : AppText.button).copyWith(color: fg);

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

    // DESIGN.md 49.5: flat, clean pills in Petaly's pinks (no gloss, no
    // shadow, no dark fill), like the clean modern apps the owner showed.
    final decoration = switch (variant) {
      LumaButtonVariant.primary => const ShapeDecoration(
        color: LumaGloss.rose,
        shape: StadiumBorder(),
      ),
      LumaButtonVariant.secondary => const ShapeDecoration(
        color: LumaGloss.blush,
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
        position: DecorationPosition.background,
        child: DecoratedBox(
          decoration: const BoxDecoration(),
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

/// Shared "premium" finish for buttons and action discs (DESIGN.md 49.2):
/// a wine glow, a pink glow, a pearl fill and a top sheen.
abstract final class LumaGloss {
  static const wineGlow = [
    BoxShadow(color: Color(0x557A2E52), blurRadius: 18, offset: Offset(0, 8)),
    BoxShadow(color: Color(0x33F2A7BE), blurRadius: 28, offset: Offset(0, 12)),
  ];

  static const pinkGlow = [
    BoxShadow(color: Color(0x2EC2577F), blurRadius: 18, offset: Offset(0, 8)),
  ];

  /// Icon circle of secondary buttons and Ask suggestions.
  static const roseSoft = Color(0xFFF9DCE5);

  /// Flat button fills (DESIGN.md 49.5): rose for the main action, blush for
  /// the others, both with wine ink.
  static const rose = Color(0xFFF5AFC5);
  static const blush = Color(0xFFF8E3EA);
  static const ink = Color(0xFF5A1F3D);

  /// White to blush, for light buttons and discs.
  static const pearl = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFFCEEF3)],
  );

  /// Soft light on the top half, like glass catching a window.
  static const sheen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.center,
    colors: [Color(0x38FFFFFF), Color(0x00FFFFFF)],
  );
}
