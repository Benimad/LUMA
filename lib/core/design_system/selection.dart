import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/motion.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

/// Pastel tile with a duotone Phosphor icon: plum line, white fill.
/// The app's "illustration" unit for choices and symptoms.
/// [square] gives a rounded square (cards, DESIGN.md 11); otherwise a circle.
class LumaIconBadge extends StatelessWidget {
  const LumaIconBadge({
    super.key,
    required this.icon,
    this.tint = AppColors.peach,
    this.size = 48,
    this.square = false,
  });

  /// A [PhosphorIconsDuotone] icon (regular icons work too).
  final IconData icon;
  final Color tint;
  final double size;
  final bool square;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: square
          ? ShapeDecoration(
              color: tint,
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(size * 0.3),
              ),
            )
          : BoxDecoration(color: tint, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: PhosphorIcon(
        icon,
        size: size * 0.52,
        color: AppColors.plum,
        duotoneSecondaryColor: AppColors.surface,
        duotoneSecondaryOpacity: 0.9,
      ),
    );
  }
}

/// Round check badge: an empty ring, or berry with a tick that pops in.
class _CheckBadge extends StatelessWidget {
  const _CheckBadge({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: LumaMotion.select,
      curve: Curves.easeOut,
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppColors.primary : AppColors.surface,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.outline,
          width: 1.5,
        ),
      ),
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: LumaMotion.select,
        curve: Curves.easeOutBack,
        child: const Icon(
          PhosphorIconsBold.check,
          size: 13,
          color: AppColors.onStrongFill,
        ),
      ),
    );
  }
}

ShapeDecoration _tileDecoration(bool selected) => ShapeDecoration(
  color: selected ? AppColors.primarySoft : AppColors.surface,
  shape: RoundedSuperellipseBorder(
    borderRadius: const BorderRadius.all(Radius.circular(20)),
    side: BorderSide(
      color: selected ? AppColors.primary : AppColors.hairline,
      width: selected ? 1.5 : 1,
    ),
  ),
  shadows: selected
      ? const [
          BoxShadow(
            color: Color(0x1FB4485F),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ]
      : const [
          BoxShadow(
            color: Color(0x0A2E2530),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
);

/// A full-width answer row: optional icon tile, label, optional sub-line and
/// a check badge. When selected, an optional [detail] line slides open under
/// the label (the answer explains itself).
class LumaChoiceTile extends StatelessWidget {
  const LumaChoiceTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.detail,
    this.icon,
    this.tint = AppColors.peach,
    this.multi = false,
  });

  final String label;
  final String? subtitle;
  final String? detail;
  final IconData? icon;
  final Color tint;
  final bool selected;
  final bool multi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: !multi,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedContainer(
          duration: LumaMotion.select,
          curve: Curves.easeOut,
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: 14,
          ),
          decoration: _tileDecoration(selected),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null) ...[
                LumaIconBadge(icon: icon!, tint: tint, size: 40, square: true),
                const SizedBox(width: AppSpacing.md),
              ],
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: icon != null ? 2 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(label, style: AppText.label),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: AppText.bodySmall),
                      ],
                      AnimatedSize(
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topLeft,
                        child: selected && detail != null
                            ? Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  detail!,
                                  style: AppText.bodySmall.copyWith(
                                    color: AppColors.plumSoft,
                                  ),
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Padding(
                padding: EdgeInsets.only(top: icon != null ? 8 : 0),
                child: _CheckBadge(selected: selected),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A grid card (Alma style): icon tile top left, check badge top right,
/// label (and an optional short line) underneath.
class LumaChoiceCard extends StatelessWidget {
  const LumaChoiceCard({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.tint = AppColors.peach,
    this.multi = false,
    this.compact = false,
  });

  final String label;
  final String? subtitle;
  final IconData icon;
  final Color tint;
  final bool selected;
  final bool multi;

  /// Tighter padding and a smaller tile (symptom grids).
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: !multi,
      child: LumaPressable(
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedContainer(
          duration: LumaMotion.select,
          curve: Curves.easeOut,
          padding: EdgeInsets.all(compact ? 14 : AppSpacing.lg),
          decoration: _tileDecoration(selected),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedScale(
                    scale: selected ? 1.06 : 1,
                    duration: LumaMotion.select,
                    curve: Curves.easeOutBack,
                    child: LumaIconBadge(
                      icon: icon,
                      tint: tint,
                      size: compact ? 40 : 48,
                      square: true,
                    ),
                  ),
                  const Spacer(),
                  _CheckBadge(selected: selected),
                ],
              ),
              SizedBox(height: compact ? AppSpacing.md : AppSpacing.lg),
              Text(label, style: AppText.label),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: AppText.bodySmall),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
