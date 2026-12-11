import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Colours sampled from design/reference_onboarding_v5.png.
abstract final class RefColors {
  static const title = Color(0xFF5A1F3D);
  static const body = Color(0xFF654A5A);
  static const rose = Color(0xFFE07A98);
  static const roseSoft = Color(0xFFF9DCE5);
  static const track = Color(0xFFF3D3DE);
  static const border = Color(0xFFF1D4DE);
  static const card = Color(0xB3FFFFFF);
}

abstract final class RefText {
  // v5 (DESIGN.md 47): onboarding titles in Newsreader Display.
  static const title = TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 31,
    height: 1.18,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.7,
    color: RefColors.title,
  );
  static const body = TextStyle(
    fontFamily: AppFonts.brand,
    fontSize: 16.5,
    height: 1.42,
    fontWeight: FontWeight.w400,
    color: RefColors.body,
  );
  static const label = TextStyle(
    fontFamily: AppFonts.brand,
    fontSize: 15.5,
    height: 1.25,
    fontWeight: FontWeight.w500,
    color: RefColors.title,
  );
}

/// An illustration cut from the reference, with feathered edges so it melts
/// into the blush background, popping in and then floating.
class RefArt extends StatelessWidget {
  const RefArt(
    this.name, {
    super.key,
    required this.height,
    this.motion = ArtMotion.float,
    this.feather = true,
    this.alignment = Alignment.center,
  });

  final String name;
  final double height;
  final ArtMotion motion;
  final bool feather;

  /// Where the art sits in its box ([Alignment.bottomCenter] for the
  /// full-width scenes of welcome and all set).
  final Alignment alignment;

  /// Reference crops that were 3D objects; they draw as an integrated glyph
  /// hero now (DESIGN.md 40.2). Scenes (woman, flowers, logo) stay art.
  static const glyphArt = <String, String>{
    'ref_bell': 'bell',
    'ref_calendar': 'calendar',
    'ref_check': 'check',
    'ref_cycle': 'drop',
    'ref_flower': 'tulip',
    'ref_focus_cycle': 'drop',
    'ref_focus_pregnancy': 'baby',
    'ref_focus_symptoms': 'lotus',
    'ref_goal_learn': 'seedling',
    'ref_goal_pregnancy': 'baby',
    'ref_goal_symptoms': 'heart',
    'ref_goal_track': 'calendar',
    'ref_leaves': 'herb',
    'ref_robot': 'thinking',
  };

  @override
  Widget build(BuildContext context) {
    final glyph = glyphArt[name];
    if (glyph != null) {
      return RefEmojiArt(glyph, size: height * 0.8, motion: motion);
    }
    Widget image = Image.asset(
      'assets/illustrations/$name.png',
      height: height,
      width: feather ? null : double.infinity,
      fit: BoxFit.contain,
      alignment: alignment,
      filterQuality: FilterQuality.high,
      excludeFromSemantics: true,
    );
    // The crops carry their own rectangle of background: fade every edge so
    // the art melts into the blush page instead of sitting in a box. Scenes
    // (feather: false) only fade top and bottom; they span the full width.
    Shader fade(Rect r, Alignment from, Alignment to, double edge) =>
        LinearGradient(
          begin: from,
          end: to,
          colors: const [
            Color(0x00000000),
            Color(0xFF000000),
            Color(0xFF000000),
            Color(0x00000000),
          ],
          stops: [0, edge, 1 - edge, 1],
        ).createShader(r);
    image = ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (r) => feather
          ? fade(r, Alignment.topCenter, Alignment.bottomCenter, 0.12)
          : fade(r, Alignment.topCenter, Alignment.bottomCenter, 0.06),
      child: image,
    );
    if (feather) {
      image = ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) =>
            fade(r, Alignment.centerLeft, Alignment.centerRight, 0.1),
        child: image,
      );
    }
    return ExcludeSemantics(
      child: AnimatedArt(motion: motion, child: image),
    );
  }
}

/// Centred title and subtitle of a step.
class RefHeader extends StatelessWidget {
  const RefHeader({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StaggerIn(
          index: 1,
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: RefText.title,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          StaggerIn(
            index: 2,
            child: Text(
              subtitle!,
              style: RefText.body,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }
}

/// "‹  ━━━━──────  1 / 8"
class RefTopBar extends StatelessWidget {
  const RefTopBar({
    super.key,
    required this.step,
    required this.total,
    required this.onBack,
  });

  final int step;
  final int total;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          LumaPressable(
            onPressed: onBack,
            semanticLabel: context.l10n.commonBack,
            pressedScale: 0.9,
            child: const SizedBox.square(
              dimension: 40,
              child: LumaIcon(
                // Phosphor icons mirror by themselves in RTL.
                Ix.chevronLeft,
                size: 24,
                color: RefColors.title,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Semantics(
              label: context.l10n.onbStepOf(step, total),
              child: ExcludeSemantics(
                child: ClipRRect(
                  borderRadius: AppRadii.pillBorder,
                  child: SizedBox(
                    height: 4,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const ColoredBox(color: RefColors.track),
                        TweenAnimationBuilder<double>(
                          tween: Tween(end: step / total),
                          duration: const Duration(milliseconds: 420),
                          curve: Curves.easeOutCubic,
                          builder: (context, v, _) => FractionallySizedBox(
                            alignment: AlignmentDirectional.centerStart,
                            widthFactor: v,
                            child: const DecoratedBox(
                              decoration: BoxDecoration(
                                color: RefColors.rose,
                                borderRadius: AppRadii.pillBorder,
                              ),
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
          const SizedBox(width: 14),
          ExcludeSemantics(
            child: Text(
              '$step / $total',
              style: RefText.label.copyWith(
                fontWeight: FontWeight.w500,
                color: RefColors.body,
              ),
            ),
          ),
          const SizedBox(width: 6),
        ],
      ),
    );
  }
}

/// Small round page dots: the current one dark wine.
class RefDots extends StatelessWidget {
  const RefDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 5),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i == index ? RefColors.title : const Color(0xFFE6C6D1),
              ),
            ),
        ],
      ),
    );
  }
}

/// v5 (DESIGN.md 47): a white card with one soft shadow; selected adds a
/// wine border (the fill stays white).
BoxDecoration refCard({bool selected = false, double radius = 22}) =>
    BoxDecoration(
      color: const Color(0xF7FFFFFF),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: selected ? AppColors.primary : const Color(0x00FFFFFF),
        width: 1.5,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F6A2045),
          blurRadius: 18,
          spreadRadius: -4,
          offset: Offset(0, 6),
        ),
      ],
    );

/// A selectable card: art on top, label under it, a wine check in the
/// corner when selected.
class RefOptionCard extends StatelessWidget {
  const RefOptionCard({
    super.key,
    required this.label,
    this.art = '',
    this.icon,
    required this.selected,
    required this.onTap,
    this.artSize = 56,
    this.height = 150,
  });

  final String label;
  final String art;

  /// Replaces the illustration [art] (for example a [LumaEmoji]).
  final Widget? icon;
  final bool selected;
  final VoidCallback onTap;
  final double artSize;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: LumaPressable(
        pressedScale: 0.96,
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              constraints: BoxConstraints(minHeight: height),
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(8, 14, 8, 12),
              decoration: refCard(selected: selected),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedScale(
                    scale: selected ? 1.08 : 1,
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutBack,
                    child:
                        icon ??
                        (RefArt.glyphArt[art] != null
                            ? LumaEmoji(RefArt.glyphArt[art]!, size: artSize)
                            : Image.asset(
                                illustrationPath(art),
                                height: artSize,
                                filterQuality: FilterQuality.high,
                                excludeFromSemantics: true,
                              )),
                  ),
                  const SizedBox(height: 10),
                  _WordFitText(label, style: RefText.label, maxLines: 2),
                ],
              ),
            ),
            PositionedDirectional(
              top: -9,
              end: -7,
              child: AnimatedScale(
                scale: selected ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const LumaIcon(
                    Ix.check,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Centred text that never breaks inside a word: when the longest word
/// (German "Kopfschmerzen", "Schwangerschaft"…) is wider than the box, the
/// text shrinks just enough for it to fit.
class _WordFitText extends StatelessWidget {
  const _WordFitText(this.text, {required this.style, this.maxLines});

  final String text;
  final TextStyle style;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    // What the Text below really draws with (inherited letter spacing…).
    final effective = DefaultTextStyle.of(context).style.merge(style);
    return LayoutBuilder(
      builder: (context, constraints) {
        var widest = 0.0;
        for (final word in text.split(RegExp(r'\s+'))) {
          if (word.isEmpty) continue;
          final painter = TextPainter(
            text: TextSpan(text: word, style: effective),
            textDirection: direction,
            textScaler: scaler,
            maxLines: 1,
          )..layout();
          if (painter.width > widest) widest = painter.width;
          painter.dispose();
        }
        // A little slack so rounding never pushes the last letter over.
        final max = constraints.maxWidth - 2;
        final shrink = widest > max && widest > 0 ? max / widest : 1.0;
        return Text(
          text,
          style: shrink < 1
              ? style.copyWith(fontSize: (style.fontSize ?? 14) * shrink * 0.97)
              : style,
          textAlign: TextAlign.center,
          maxLines: maxLines,
        );
      },
    );
  }
}

/// "( − )   28 days   ( + )" in a card, with a pink slider under it.
class RefStepper extends StatelessWidget {
  const RefStepper({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  void _set(int v) {
    final next = v.clamp(min, max);
    if (next != value) {
      HapticFeedback.selectionClick();
      onChanged(next);
    }
  }

  Widget _round(Ix icon, String label, VoidCallback? onTap) => LumaPressable(
    onPressed: onTap,
    semanticLabel: label,
    pressedScale: 0.9,
    child: Container(
      width: 54,
      height: 54,
      decoration: const BoxDecoration(
        color: RefColors.roseSoft,
        shape: BoxShape.circle,
      ),
      child: LumaIcon(icon, size: 22, color: RefColors.title),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        Container(
          height: 104,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: refCard(radius: 22)
              .copyWith(color: const Color(0x80FCEFF3)),
          child: Row(
            children: [
              _round(
                Ix.minus,
                l.onbFewerDays,
                value > min ? () => _set(value - 1) : null,
              ),
              Expanded(
                child: Semantics(
                  value: l.onbDaysCount(value),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        transitionBuilder: (c, a) => ScaleTransition(
                          scale: Tween(begin: 0.8, end: 1.0).animate(a),
                          child: FadeTransition(opacity: a, child: c),
                        ),
                        child: Text(
                          '$value',
                          key: ValueKey(value),
                          style: RefText.title.copyWith(
                            fontSize: 42,
                            height: 1.05,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                      Text(
                        l.onbDaysUnit(value),
                        style: RefText.body.copyWith(
                          color: RefColors.title,
                          fontSize: 19,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _round(
                Ix.plus,
                l.onbMoreDays,
                value < max ? () => _set(value + 1) : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 5,
            activeTrackColor: RefColors.rose,
            inactiveTrackColor: RefColors.track,
            thumbColor: RefColors.rose,
            overlayColor: RefColors.rose.withValues(alpha: 0.12),
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 13,
              elevation: 0,
              pressedElevation: 0,
            ),
            trackShape: const RoundedRectSliderTrackShape(),
            tickMarkShape: SliderTickMarkShape.noTickMark,
            showValueIndicator: ShowValueIndicator.never,
          ),
          child: Slider(
            value: value.toDouble(),
            min: min.toDouble(),
            max: max.toDouble(),
            divisions: max - min,
            semanticFormatterCallback: (v) => l.onbDaysCount(v.round()),
            onChanged: (v) => _set(v.round()),
          ),
        ),
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$min', style: RefText.label.copyWith(fontSize: 15)),
                Text('$max', style: RefText.label.copyWith(fontSize: 15)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Bell + "Enable Notifications" + pink switch, in a card.
class RefToggleCard extends StatelessWidget {
  const RefToggleCard({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Container(
        height: 72,
        padding: const EdgeInsetsDirectional.only(start: 20, end: 14),
        decoration: refCard(radius: 18),
        child: Row(
          children: [
            const LumaIcon(Ix.notification, size: 24, color: RefColors.title),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: RefText.label.copyWith(fontSize: 17)),
            ),
            g.GlassSwitch(
              value: value,
              activeColor: RefColors.rose,
              semanticLabel: label,
              onChanged: (v) {
                HapticFeedback.selectionClick();
                onChanged(v);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// The pink "Try asking:" speech bubble.
class RefAskBubble extends StatelessWidget {
  const RefAskBubble({super.key, required this.questions});

  final List<String> questions;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BubbleTail(
        rtl: Directionality.of(context) == TextDirection.rtl,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
        decoration: BoxDecoration(
          color: RefColors.roseSoft,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.onbAskTry,
              style: RefText.label.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 15.5,
              ),
            ),
            const SizedBox(height: 6),
            for (final q in questions)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  q,
                  style: RefText.body.copyWith(color: RefColors.title),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The little tail under the bubble, on the start side (mirrored in RTL).
class _BubbleTail extends CustomPainter {
  const _BubbleTail({required this.rtl});

  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    double x(double v) => rtl ? size.width - v : v;
    final path = Path()
      ..moveTo(x(26), size.height - 2)
      ..lineTo(x(30), size.height + 12)
      ..lineTo(x(46), size.height - 2)
      ..close();
    canvas.drawPath(path, Paint()..color = RefColors.roseSoft);
  }

  @override
  bool shouldRepaint(_BubbleTail old) => old.rtl != rtl;
}

/// The quiet grey "Skip for now" link under the main button.
class RefSkipLink extends StatelessWidget {
  const RefSkipLink({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      onPressed: onPressed,
      semanticLabel: label,
      pressedScale: 0.96,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: ExcludeSemantics(
          child: Text(label, style: RefText.body.copyWith(fontSize: 15.5)),
        ),
      ),
    );
  }
}

/// The hero mark of a question screen (DESIGN.md 40.2): a duotone glyph
/// in wine inside soft blush rings that fade into the background, so it
/// reads as part of the screen, not a sticker on top of it.
class RefEmojiArt extends StatelessWidget {
  const RefEmojiArt(
    this.name, {
    super.key,
    this.size = 150,
    this.motion = ArtMotion.float,
    this.pink = false,
    this.illustration,
  });

  /// An old emoji key; picks the glyph (see [LumaEmoji.glyphs]).
  final String name;
  final double size;
  final ArtMotion motion;
  final bool pink;

  /// Kept for old callers; the 3D art is no longer drawn.
  final String? illustration;

  /// Flat SVG spot illustrations (codex-task/14_ONBOARDING_SPOTS.md) in
  /// `assets/spots/<name>.svg`. A name listed here draws its spot; every
  /// other name keeps the glyph disc below.
  static const spots = <String>{
    'baby',
    'bell',
    'calendar',
    'check',
    'days',
    'drop',
    'herb',
    'hibiscus',
    'hourglass',
    'shield',
    'thinking',
    'tulip',
  };

  @override
  Widget build(BuildContext context) {
    if (spots.contains(name)) {
      return ExcludeSemantics(
        child: AnimatedArt(
          motion: motion,
          child: SvgPicture.asset(
            'assets/spots/$name.svg',
            width: size,
            height: size,
          ),
        ),
      );
    }
    final glyph = LumaEmoji.glyphs[name] ?? Ix.bulk('sparkle');
    final core = size * 0.56;
    return ExcludeSemantics(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer glow that melts into the page.
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x99FFFFFF),
                    Color(0x40F4C9D8),
                    Color(0x00F4C9D8),
                  ],
                  stops: [0.35, 0.7, 1],
                ),
              ),
            ),
            // A thin ring, like a petal outline.
            Container(
              width: size * 0.8,
              height: size * 0.8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0x33B5527A)),
              ),
            ),
            AnimatedArt(
              motion: motion,
              child: Container(
                width: core,
                height: core,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFFAFC), Color(0xFFF7DCE6)],
                  ),
                  border: Border.all(color: const Color(0xFFFFFFFF), width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x267A2E52),
                      blurRadius: 24,
                      spreadRadius: -6,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: LumaIcon(
                  glyph,
                  size: core * 0.5,
                  color: RefColors.title,
                ),
              ),
            ),
            PositionedDirectional(
              top: size * 0.14,
              end: size * 0.16,
              child: LumaIcon(
                Ix.bold('sparkle'),
                size: size * 0.09,
                color: const Color(0xCCE48AAA),
              ),
            ),
            PositionedDirectional(
              bottom: size * 0.2,
              start: size * 0.12,
              child: Container(
                width: size * 0.045,
                height: size * 0.045,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x99E48AAA),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One answer in a vertical list: emoji, label, hint, a round marker, and a
/// short note that opens under it once chosen.
class RefChoiceTile extends StatelessWidget {
  const RefChoiceTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.detail,
    this.emoji,
    this.multi = false,
  });

  final String label;
  final String? subtitle;
  final String? detail;
  final String? emoji;
  final bool selected;
  final bool multi;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: refCard(selected: selected),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (emoji != null) ...[
                      LumaEmoji(emoji!, size: 34),
                      const SizedBox(width: 14),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: RefText.label.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (subtitle != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitle!,
                              style: RefText.body.copyWith(fontSize: 13.5),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    RefMarker(selected: selected, square: multi),
                  ],
                ),
                if (selected && detail != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    detail!,
                    style: RefText.body.copyWith(
                      fontSize: 14,
                      color: RefColors.title,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Round (or rounded-square) marker: empty ring, or rose with a white check.
class RefMarker extends StatelessWidget {
  const RefMarker({super.key, required this.selected, this.square = false});

  final bool selected;
  final bool square;

  @override
  Widget build(BuildContext context) {
    final radius = square ? BorderRadius.circular(7) : null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: square ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: radius,
        color: selected ? AppColors.primary : const Color(0x00FFFFFF),
        border: Border.all(
          color: selected ? AppColors.primary : const Color(0xFFD9B3C2),
          width: 1.5,
        ),
      ),
      child: AnimatedScale(
        scale: selected ? 1 : 0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutBack,
        child: const LumaIcon(Ix.check, size: 13, color: Colors.white),
      ),
    );
  }
}

/// A consent line with a check box: the whole row is tappable.
class RefConsentRow extends StatelessWidget {
  const RefConsentRow({
    super.key,
    required this.text,
    required this.value,
    required this.onChanged,
    this.compact = false,
  });

  final String text;

  /// Tighter spacing and type, so a page of agreements fits one screen.
  final bool compact;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      label: text,
      child: ExcludeSemantics(
        child: LumaPressable(
          pressedScale: 0.98,
          onPressed: () {
            HapticFeedback.selectionClick();
            onChanged(!value);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: compact ? 5 : 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: RefMarker(selected: value, square: true),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: RefText.body.copyWith(
                      fontSize: compact ? 14 : 15,
                      height: compact ? 1.3 : null,
                      color: RefColors.title,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The frosted pill text field of the name screen.
class RefTextField extends StatelessWidget {
  const RefTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hint;
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: c, width: w),
    );
    return DecoratedBox(
      decoration: refCard(radius: 20),
      child: TextField(
        controller: controller,
        maxLength: 40,
        textAlign: TextAlign.center,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        onSubmitted: (_) => onSubmitted?.call(),
        style: RefText.title.copyWith(fontSize: 22),
        cursorColor: RefColors.rose,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: RefText.body.copyWith(color: const Color(0xFFB596A6)),
          counterText: '',
          filled: false,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          border: border(const Color(0x00000000)),
          enabledBorder: border(const Color(0x00000000)),
          focusedBorder: border(RefColors.rose, 1.5),
        ),
      ),
    );
  }
}
