import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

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

  static const glyphs = <String, Ix>{
    'acne': Ix.bulk('blend'),
    'baby': Ix.bulk('baby'),
    'backpain': Ix.bulk('bandaid'),
    'bell': Ix.bulk('notification'),
    'bloating': Ix.bulk('party'),
    'blossom': Ix.bulk('flower'),
    'book': Ix.bulk('book'),
    'bouquet': Ix.bulk('flower'),
    'calendar': Ix.bulk('calendar_dots'),
    'check': Ix.bulk('check_circle'),
    'cramps': Ix.bulk('flash'),
    'cravings': Ix.bulk('cookie'),
    'drop': Ix.bulk('drop'),
    'eyes': Ix.bulk('eye'),
    'fatigue': Ix.bulk('battery_low'),
    'feelgood': Ix.bulk('sunrise'),
    'headache': Ix.bulk('brain'),
    'heart': Ix.bulk('heart'),
    'herb': Ix.bulk('leaf'),
    'hibiscus': Ix.bulk('flower'),
    'hourglass': Ix.bulk('hourglass'),
    'irregular': Ix.bulk('pulse'),
    'locked': Ix.bulk('lock'),
    'lotus': Ix.bulk('flower'),
    'mixed': Ix.bulk('emoji_calm'),
    'moon': Ix.bulk('moon'),
    'nausea': Ix.bulk('spiral'),
    'party': Ix.bulk('party'),
    'regular': Ix.bulk('calendar_check'),
    'rose': Ix.bulk('flower'),
    'seedling': Ix.bulk('leaf'),
    'shield': Ix.bulk('shield_check'),
    'smiling': Ix.bulk('emoji_happy'),
    'sparkles': Ix.bulk('sparkle'),
    'thinking': Ix.bulk('message'),
    'tulip': Ix.bulk('flower'),
    'wastebasket': Ix.bulk('trash'),
    'worried': Ix.bulk('emoji_anxious'),
  };

  @override
  Widget build(BuildContext context) {
    final glyph = glyphs[name] ?? Ix.bulk('sparkle');
    if (size < 32) {
      return LumaIcon(glyph, size: size * 0.92, color: AppColors.primary);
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
      child: LumaIcon(glyph, size: size * 0.5, color: AppColors.primary),
    );
  }
}

/// Pastel tile with a duotone Phosphor icon: plum line, white fill.
/// [square] gives a rounded square; otherwise a circle.
class LumaIconBadge extends StatelessWidget {
  const LumaIconBadge({
    super.key,
    required this.icon,
    Color? tint,
    this.size = 48,
    this.square = false,
  })
    // Named parameters cannot be private, so the default lives in a getter.
    // ignore: prefer_initializing_formals
    : _tint = tint;

  /// Drawn as a line icon (bulk reads too heavy on the pastel tile).
  final Ix icon;
  final Color? _tint;
  Color get tint => _tint ?? AppColors.peach;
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
      child: LumaIcon(icon.asLinear, size: size * 0.5, color: AppColors.plum),
    );
  }
}

/// Small round check: empty ring, or berry (or white on berry) with a tick.
class _Check extends StatelessWidget {
  const _Check({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final fill = AppColors.primary;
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
        child: LumaIcon(Ix.check, size: 12, color: AppColors.onStrongFill),
      ),
    );
  }
}

const _tileRadius = BorderRadius.all(Radius.circular(22));

/// A full-width answer (DESIGN.md 47): a white rounded tile with an optional
/// [emoji] or [icon] and a radio on the end. Selected: wine border, filled
/// radio, and an optional [detail] slides open under the label.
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
    Color? tint,
    this.multi = false,
  })
    // Named parameters cannot be private, so the default lives in a getter.
    // ignore: prefer_initializing_formals
    : _tint = tint;

  final String label;
  final String? subtitle;
  final String? detail;

  /// A `LumaEmoji` glyph key. Wins over [icon].
  final String? emoji;
  final Ix? icon;
  final Color? _tint;
  Color get tint => _tint ?? AppColors.peach;
  final bool selected;
  final bool multi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // v5 (DESIGN.md 47): the tile stays white; selection is a wine border
    // and a filled radio (single) or check (multi) on the end.
    final fg = AppColors.plum;
    final fgSoft = AppColors.plumMuted;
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
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: ShapeDecoration(
            color: AppColors.surface,
            shape: RoundedSuperellipseBorder(
              borderRadius: _tileRadius,
              side: BorderSide(
                color: selected ? AppColors.primary : const Color(0x00000000),
                width: 1.5,
              ),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x0F6A2045),
                blurRadius: 18,
                spreadRadius: -4,
                offset: Offset(0, 6),
              ),
            ],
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
                      Text(
                        label,
                        style: AppText.label.copyWith(
                          color: fg,
                          fontWeight: FontWeight.w500,
                        ),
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
              const SizedBox(width: AppSpacing.md),
              Padding(
                padding: EdgeInsets.only(top: leading != null ? 6 : 0),
                child: _Check(selected: selected),
              ),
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
    Color? tint,
    this.multi = false,
    this.compact = false,
    this.illustration,
  })
    // Named parameters cannot be private, so the default lives in a getter.
    // ignore: prefer_initializing_formals
    : _tint = tint;

  /// Original illustration that replaces [emoji] once its PNG exists.
  final String? illustration;

  final String label;
  final String? subtitle;
  final String? emoji;
  final Ix? icon;
  final Color? _tint;
  Color get tint => _tint ?? AppColors.peach;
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
      : LumaIconBadge(icon: icon ?? Ix.bulk('sparkle'), size: size);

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

/// Icon for each stored mood value (day sheet, Insights).
const moodIcons = <String, Ix>{
  'calm': Ix.flower,
  'happy': Ix.emojiHappy,
  'energetic': Ix.flash,
  'sad': Ix.emojiSad,
  'irritable': Ix.emojiAngry,
  'anxious': Ix.emojiAnxious,
  'sensitive': Ix.heartSlash,
  'swings': Ix.waves,
};
