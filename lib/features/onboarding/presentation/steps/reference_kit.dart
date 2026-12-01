import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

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
  static const title = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 29,
    height: 1.18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    color: RefColors.title,
  );
  static const body = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 16.5,
    height: 1.42,
    fontWeight: FontWeight.w400,
    color: RefColors.body,
  );
  static const label = TextStyle(
    fontFamily: AppFonts.body,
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

  @override
  Widget build(BuildContext context) {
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
  const RefTopBar({super.key, required this.step, required this.onBack});

  final int step;
  final VoidCallback onBack;

  static const total = 8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Row(
        children: [
          LumaPressable(
            onPressed: onBack,
            semanticLabel: 'Back',
            pressedScale: 0.9,
            child: const SizedBox.square(
              dimension: 40,
              child: Icon(
                PhosphorIconsRegular.caretLeft,
                size: 24,
                color: RefColors.title,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Semantics(
              label: 'Step $step of $total',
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
                            alignment: Alignment.centerLeft,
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

/// Frosted white card with a hairline rose border (reference cards).
BoxDecoration refCard({bool selected = false, double radius = 18}) =>
    BoxDecoration(
      color: selected ? RefColors.roseSoft : RefColors.card,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: selected ? RefColors.rose : RefColors.border,
        width: selected ? 1.6 : 1,
      ),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0F7A2E52),
          blurRadius: 18,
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
    required this.art,
    required this.selected,
    required this.onTap,
    this.artSize = 56,
    this.height = 150,
  });

  final String label;
  final String art;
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
                    child: Image.asset(
                      'assets/illustrations/$art.png',
                      height: artSize,
                      filterQuality: FilterQuality.high,
                      excludeFromSemantics: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    label,
                    style: RefText.label,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
            Positioned(
              top: -9,
              right: -7,
              child: AnimatedScale(
                scale: selected ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutBack,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: RefColors.rose,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    PhosphorIconsBold.check,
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

  Widget _round(IconData icon, String label, VoidCallback? onTap) =>
      LumaPressable(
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
          child: Icon(icon, size: 22, color: RefColors.title),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 104,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: refCard(
            radius: 22,
          ).copyWith(color: const Color(0x80FCEFF3)),
          child: Row(
            children: [
              _round(
                PhosphorIconsBold.minus,
                'Fewer days',
                value > min ? () => _set(value - 1) : null,
              ),
              Expanded(
                child: Semantics(
                  value: '$value days',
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
                        'days',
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
                PhosphorIconsBold.plus,
                'More days',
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
            semanticFormatterCallback: (v) => '${v.round()} days',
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
        padding: const EdgeInsets.only(left: 20, right: 14),
        decoration: refCard(radius: 18),
        child: Row(
          children: [
            const Icon(
              PhosphorIconsRegular.bell,
              size: 24,
              color: RefColors.title,
            ),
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
      painter: const _BubbleTail(),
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
              'Try asking:',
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
                  '“$q”',
                  style: RefText.body.copyWith(color: RefColors.title),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BubbleTail extends CustomPainter {
  const _BubbleTail();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(26, size.height - 2)
      ..lineTo(30, size.height + 12)
      ..lineTo(46, size.height - 2)
      ..close();
    canvas.drawPath(path, Paint()..color = RefColors.roseSoft);
  }

  @override
  bool shouldRepaint(_BubbleTail old) => false;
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
