import 'package:flutter/widgets.dart';

/// Pink flower decorations (DESIGN.md 49, codex-task/11_FLOWER_DECOR_PROMPTS.md).
///
/// Each file lives in `assets/decor/<name>.png` (transparent PNG). A name
/// only shows once it is listed in [available], so the app never asks for a
/// file that is not there yet. Purely decorative: no semantics, no taps.
abstract final class LumaDecor {
  /// Add a name here after saving its PNG in assets/decor/.
  static const available = <String>{
    'corner_top_right',
    'corner_bottom_left',
    'card_sprig',
    'card_sprig_small',
    'bouquet',
    'single_bloom',
    'petals_scatter',
    'lotus',
    'branch_divider',
  };

  static bool has(String name) => available.contains(name);

  static Widget image(String name, {double? width, double? height}) =>
      Image.asset(
        'assets/decor/$name.png',
        width: width,
        height: height,
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        filterQuality: FilterQuality.medium,
      );
}

/// One flower decoration, or nothing while its file is missing.
class FlowerDecor extends StatelessWidget {
  const FlowerDecor(this.name, {super.key, this.width, this.opacity = 1});

  final String name;
  final double? width;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    if (!LumaDecor.has(name)) return const SizedBox.shrink();
    return IgnorePointer(
      child: Opacity(
        opacity: opacity,
        child: LumaDecor.image(name, width: width),
      ),
    );
  }
}

/// The two corner branches of the screen background: top right and bottom
/// left, as in the mockups. Sits behind all content.
class FlowerCorners extends StatelessWidget {
  const FlowerCorners({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width.clamp(0, 600).toDouble();
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: FlowerDecor('corner_top_right', width: w * 0.42),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: FlowerDecor(
              'corner_bottom_left',
              width: w * 0.38,
              opacity: 0.9,
            ),
          ),
        ],
      ),
    );
  }
}

/// A thin flowering branch between sections (end of Insights, Settings).
class FlowerDivider extends StatelessWidget {
  const FlowerDivider({super.key});

  @override
  Widget build(BuildContext context) {
    if (!LumaDecor.has('branch_divider')) return const SizedBox.shrink();
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: SizedBox(
          width: 240,
          height: 32,
          child: ClipRect(
            child: OverflowBox(
              maxHeight: 60,
              child: FlowerDecor('branch_divider', width: 240),
            ),
          ),
        ),
      ),
    );
  }
}
