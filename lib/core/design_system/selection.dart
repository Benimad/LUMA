import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/illustration.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';
import 'package:cycle_app/core/design_system/motion.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

/// Petaly's illustrated icon (DESIGN.md 40.2). It replaced the 3D emoji:
/// a duotone Phosphor glyph in wine, on a soft blush disc when it is shown
/// on its own (32 pt and up), or bare when it sits inside a container.
/// [name] keeps the old emoji keys so every caller switched at once.
/// Decorative: screen readers read the label next to it.
class LumaEmoji extends StatelessWidget {
  const LumaEmoji(this.name, {super.key, this.size = 40, this.pink = false});

  final String name;
  final double size;

  /// Kept for old callers; every glyph is in the rose/wine range now.
  final bool pink;

  static const glyphs = <String, IconData>{
    'acne': PhosphorIconsDuotone.circlesThree,
    'baby': PhosphorIconsDuotone.baby,
    'backpain': PhosphorIconsDuotone.bandaids,
    'bell': PhosphorIconsDuotone.bell,
    'bloating': PhosphorIconsDuotone.balloon,
    'blossom': PhosphorIconsDuotone.flower,
    'book': PhosphorIconsDuotone.bookOpen,
    'bouquet': PhosphorIconsDuotone.flowerTulip,
    'calendar': PhosphorIconsDuotone.calendarDots,
    'check': PhosphorIconsDuotone.checkCircle,
    'cramps': PhosphorIconsDuotone.lightning,
    'cravings': PhosphorIconsDuotone.cookie,
    'drop': PhosphorIconsDuotone.drop,
    'eyes': PhosphorIconsDuotone.eye,
    'fatigue': PhosphorIconsDuotone.batteryLow,
    'feelgood': PhosphorIconsDuotone.sunHorizon,
    'headache': PhosphorIconsDuotone.headCircuit,
    'heart': PhosphorIconsDuotone.heart,
    'herb': PhosphorIconsDuotone.leaf,
    'hibiscus': PhosphorIconsDuotone.flower,
    'hourglass': PhosphorIconsDuotone.hourglass,
    'irregular': PhosphorIconsDuotone.waveSine,
    'locked': PhosphorIconsDuotone.lockKey,
    'lotus': PhosphorIconsDuotone.flowerLotus,
    'mixed': PhosphorIconsDuotone.smileyMeh,
    'moon': PhosphorIconsDuotone.moon,
    'nausea': PhosphorIconsDuotone.spiral,
    'party': PhosphorIconsDuotone.confetti,
    'regular': PhosphorIconsDuotone.calendarCheck,
    'rose': PhosphorIconsDuotone.flower,
    'seedling': PhosphorIconsDuotone.plant,
    'shield': PhosphorIconsDuotone.shieldCheck,
    'smiling': PhosphorIconsDuotone.smiley,
    'sparkles': PhosphorIconsDuotone.sparkle,
    'thinking': PhosphorIconsDuotone.chatCircleDots,
    'tulip': PhosphorIconsDuotone.flowerTulip,
    'wastebasket': PhosphorIconsDuotone.trash,
    'worried': PhosphorIconsDuotone.smileyNervous,
  };

  @override
  Widget build(BuildContext context) {
    final glyph = glyphs[name] ?? PhosphorIconsDuotone.sparkle;
    if (size < 32) {
      return PhosphorIcon(
        glyph,
        size: size * 0.92,
        color: AppColors.primary,
        duotoneSecondaryColor: AppColors.rose,
        duotoneSecondaryOpacity: 0.35,
      );
    }
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF4F7), Color(0xFFF6D6E2)],
        ),
        border: Border.all(color: const Color(0xFFFFFFFF), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0x1F7A2E52),
            blurRadius: size * 0.22,
            spreadRadius: -size * 0.04,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: PhosphorIcon(
        glyph,
        size: size * 0.5,
        color: AppColors.primary,
        duotoneSecondaryColor: AppColors.rose,
        duotoneSecondaryOpacity: 0.4,
      ),
    );
  }
}

/// Pastel tile with a duotone Phosphor icon: plum line, white fill.
/// [square] gives a rounded square; otherwise a circle.
class LumaIconBadge extends StatelessWidget {
  const LumaIconBadge({
    super.key,
    this.icon,
    this.ix,
    this.tint = AppColors.peach,
    this.size = 48,
    this.square = false,
  }) : assert(icon != null || ix != null);

  /// A [PhosphorIconsDuotone] icon (regular icons work too).
  final IconData? icon;

  /// SVG icon (Iconsax), drawn bulk; wins over [icon].
  final Ix? ix;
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
      child: ix != null
          ? LumaIcon(ix!.bulk, size: size * 0.5, color: AppColors.plum)
          : PhosphorIcon(
              icon!,
              size: size * 0.52,
              color: AppColors.plum,
              duotoneSecondaryColor: AppColors.surface,
              duotoneSecondaryOpacity: 0.9,
            ),
    );
  }
}

/// Small round check: empty ring, or berry (or white on berry) with a tick.
class _Check extends StatelessWidget {
  const _Check({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    const fill = AppColors.primary;
    return AnimatedContainer(
      duration: LumaMotion.select,
      curve: Curves.easeOut,
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? fill : const Color(0x00000000),
        border: Border.all(
          color: selected ? fill : AppColors.outline,
          width: 1.5,
        ),
      ),
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: LumaMotion.select,
        curve: Curves.easeOutBack,
        child: Icon(
          PhosphorIconsBold.check,
          size: 12,
          color: AppColors.onStrongFill,
        ),
      ),
    );
  }
}

const _tileRadius = BorderRadius.all(Radius.circular(18));

/// A full-width answer (Flo pattern, Petaly style): a soft blush-grey tile
/// with an optional 3D [emoji] or [icon]. Single choice: when selected the
/// tile turns berry with white text, and an optional [detail] slides open
/// under the label. Multi choice: the tile tints and a check appears.
class LumaChoiceTile extends StatelessWidget {
  const LumaChoiceTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.detail,
    this.emoji,
    this.icon,
    this.tint = AppColors.peach,
    this.multi = false,
  });

  final String label;
  final String? subtitle;
  final String? detail;

  /// A `LumaEmoji` glyph key. Wins over [icon].
  final String? emoji;
  final IconData? icon;
  final Color tint;
  final bool selected;
  final bool multi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final berry = selected && !multi;
    final fg = berry ? AppColors.onStrongFill : AppColors.plum;
    final fgSoft = berry
        ? AppColors.onStrongFill.withValues(alpha: 0.85)
        : AppColors.plumMuted;
    final leading = emoji != null
        ? LumaEmoji(emoji!, size: 34)
        : icon != null
        ? LumaIconBadge(icon: icon!, tint: tint, size: 38, square: true)
        : null;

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
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: ShapeDecoration(
            color: berry
                ? AppColors.primary
                : selected
                ? AppColors.primarySoft
                : AppColors.tile,
            shape: RoundedSuperellipseBorder(
              borderRadius: _tileRadius,
              side: selected && multi
                  ? const BorderSide(color: AppColors.primary, width: 1.5)
                  : BorderSide.none,
            ),
            shadows: berry
                ? const [
                    BoxShadow(
                      color: Color(0x33B4485F),
                      blurRadius: 18,
                      spreadRadius: -6,
                      offset: Offset(0, 10),
                    ),
                  ]
                : const [],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (leading != null) ...[leading, const SizedBox(width: 14)],
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: leading != null ? 6 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 220),
                        style: AppText.label.copyWith(color: fg),
                        child: Text(label),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: AppText.bodySmall.copyWith(color: fgSoft),
                        ),
                      ],
                      AnimatedSize(
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeOutCubic,
                        alignment: AlignmentDirectional.topStart,
                        child: selected && detail != null
                            ? Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  detail!,
                                  style: AppText.bodySmall.copyWith(
                                    color: fgSoft,
                                    height: 1.45,
                                  ),
                                ),
                              )
                            : const SizedBox(width: double.infinity),
                      ),
                    ],
                  ),
                ),
              ),
              if (multi) ...[
                const SizedBox(width: AppSpacing.md),
                Padding(
                  padding: EdgeInsets.only(top: leading != null ? 6 : 0),
                  child: _Check(selected: selected),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Art that reads off-palette in its original colours.
const _pinkArt = {'calendar', 'bell', 'shield'};

/// A grid card: a big 3D [emoji] (or [icon]) above a centred label.
/// Selected: berry border and a small check in the corner.
/// [compact] = the round symptom style: a tinted disc with the emoji and the
/// label under it, no card.
class LumaChoiceCard extends StatelessWidget {
  const LumaChoiceCard({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.emoji,
    this.icon,
    this.subtitle,
    this.tint = AppColors.peach,
    this.multi = false,
    this.compact = false,
    this.illustration,
  });

  /// Original illustration that replaces [emoji] once its PNG exists.
  final String? illustration;

  final String label;
  final String? subtitle;
  final String? emoji;
  final IconData? icon;
  final Color tint;
  final bool selected;
  final bool multi;
  final bool compact;
  final VoidCallback onTap;

  Widget _art(double size) => LumaIllustrations.has(illustration)
      ? LumaIllustrations.image(
          illustration!,
          width: size * 1.3,
          height: size * 1.3,
        )
      : emoji != null
      ? LumaEmoji(emoji!, size: size, pink: _pinkArt.contains(emoji))
      : LumaIconBadge(icon: icon ?? PhosphorIconsDuotone.sparkle, size: size);

  @override
  Widget build(BuildContext context) {
    void tap() {
      HapticFeedback.selectionClick();
      onTap();
    }

    if (compact) {
      return Semantics(
        selected: selected,
        child: LumaPressable(
          onPressed: tap,
          pressedScale: 0.94,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    width: 76,
                    height: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? AppColors.primarySoft : tint,
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : const Color(0x00000000),
                        width: 2.5,
                      ),
                    ),
                    child: AnimatedScale(
                      scale: selected ? 1.08 : 1,
                      duration: LumaMotion.select,
                      curve: Curves.easeOutBack,
                      child: _art(42),
                    ),
                  ),
                  PositionedDirectional(
                    end: -2,
                    top: -2,
                    child: AnimatedScale(
                      scale: selected ? 1 : 0,
                      duration: LumaMotion.select,
                      curve: Curves.easeOutBack,
                      child: const _Check(selected: true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                label,
                style: AppText.labelSmall,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ],
          ),
        ),
      );
    }

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: !multi,
      child: LumaPressable(
        onPressed: tap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.fromLTRB(14, 20, 14, 18),
          decoration: ShapeDecoration(
            color: selected ? AppColors.primarySoft : AppColors.surface,
            shape: RoundedSuperellipseBorder(
              borderRadius: const BorderRadius.all(Radius.circular(22)),
              side: BorderSide(
                color: selected ? AppColors.primary : AppColors.hairline,
                width: selected ? 2 : 1,
              ),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x0F2E2530),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: tint,
                      ),
                      child: AnimatedScale(
                        scale: selected ? 1.08 : 1,
                        duration: LumaMotion.select,
                        curve: Curves.easeOutBack,
                        child: _art(44),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    label,
                    style: AppText.label,
                    textAlign: TextAlign.center,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: AppText.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
              PositionedDirectional(
                end: 0,
                top: 0,
                child: _Check(selected: selected),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
