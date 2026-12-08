import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/art_motion.dart';
import 'package:cycle_app/core/design_system/selection.dart';

/// Original Petaly illustrations in `assets/illustrations/<name>.png`
/// (design/ILLUSTRATION_BRIEF.md). Add a name here when its PNG lands; until
/// then every caller falls back to its Fluent 3D emoji.
abstract final class LumaIllustrations {
  static const available = <String>{};

  static bool has(String? name) => name != null && available.contains(name);

  static Widget image(String name, {double? width, double? height}) =>
      Image.asset(
        'assets/illustrations/$name.png',
        width: width,
        height: height,
        fit: BoxFit.contain,
        excludeFromSemantics: true,
        filterQuality: FilterQuality.medium,
      );
}

/// A 3D illustration for a step (DESIGN.md 13): one big emoji asset on a soft
/// white glow, with an optional small [badge] emoji tucked at its lower
/// right (calendar + drop, for example). Decorative.
class LumaArt extends StatelessWidget {
  const LumaArt(
    this.emoji, {
    super.key,
    this.badge,
    this.size = 132,
    this.pink = false,
    this.illustration,
    this.motion = ArtMotion.float,
  });

  final String emoji;
  final String? badge;
  final double size;

  /// See [LumaEmoji.pink].
  final bool pink;

  /// Name of an original illustration that replaces the emoji when present.
  final String? illustration;

  /// Idle motion after the pop-in.
  final ArtMotion motion;

  @override
  Widget build(BuildContext context) {
    if (LumaIllustrations.has(illustration)) {
      return ExcludeSemantics(
        child: AnimatedArt(
          motion: motion,
          child: LumaIllustrations.image(
            illustration!,
            width: size * 1.6,
            height: size * 1.3,
          ),
        ),
      );
    }
    return ExcludeSemantics(
      child: SizedBox(
        width: size * 1.45,
        height: size * 1.25,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size * 1.35,
              height: size * 1.15,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xB3FFFFFF), Color(0x00FFFFFF)],
                ),
              ),
            ),
            AnimatedArt(
              motion: motion,
              child: LumaEmoji(emoji, size: size, pink: pink),
            ),
            if (badge != null)
              Positioned(
                right: size * 0.18,
                bottom: size * 0.08,
                child: DropIn(child: LumaEmoji(badge!, size: size * 0.42)),
              ),
          ],
        ),
      ),
    );
  }
}

/// A small bed of flowers for celebratory screens.
class LumaFlowerBed extends StatelessWidget {
  const LumaFlowerBed({super.key, this.height = 120});

  final double height;

  @override
  Widget build(BuildContext context) {
    if (LumaIllustrations.has('flower_bed')) {
      return ExcludeSemantics(
        child: LumaIllustrations.image('flower_bed', height: height * 1.4),
      );
    }
    final s = height * 0.62;
    return ExcludeSemantics(
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned(
              left: 8,
              bottom: 0,
              child: Sway(child: LumaEmoji('tulip', size: s)),
            ),
            Positioned(
              left: s * 0.9,
              bottom: height * 0.18,
              child: Sway(
                phase: 0.3,
                child: LumaEmoji('blossom', size: s * 0.8),
              ),
            ),
            Sway(
              phase: 0.6,
              angle: 0.04,
              child: LumaEmoji('bouquet', size: s * 1.25),
            ),
            Positioned(
              right: s * 0.9,
              bottom: height * 0.16,
              child: Sway(
                phase: 0.15,
                child: LumaEmoji('hibiscus', size: s * 0.85),
              ),
            ),
            Positioned(
              right: 8,
              bottom: 0,
              child: Sway(phase: 0.45, child: LumaEmoji('rose', size: s)),
            ),
          ],
        ),
      ),
    );
  }
}

/// A painted Petaly scene (`assets/illustrations/scene_<name>.webp`,
/// DESIGN.md 40.3). The file carries its own faded edges (alpha), so the
/// painting melts into the blush page instead of sitting in a box.
/// Decorative.
class LumaScene extends StatelessWidget {
  const LumaScene(
    this.name, {
    super.key,
    required this.height,
    this.width,
    this.motion = ArtMotion.float,
  });

  /// One of today, ask, premium, empty, insights.
  final String name;
  final double height;
  final double? width;
  final ArtMotion motion;

  @override
  Widget build(BuildContext context) {
    final art = Image.asset(
      'assets/illustrations/scene_$name.webp',
      height: height,
      width: width,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.medium,
      excludeFromSemantics: true,
    );
    return ExcludeSemantics(
      child: motion == ArtMotion.none
          ? art
          : AnimatedArt(motion: motion, child: art),
    );
  }
}

/// Old 3D art names that now point to a painted v2 file (DESIGN.md 40.3).
const _paintedArt = <String, String>{
  'art_privacy': 'mode_privacy',
  'settings_conceive': 'mode_conceive',
  'settings_cycle': 'mode_cycle',
  'settings_energy': 'mode_energy',
  'settings_pregnancy': 'mode_pregnancy',
  'settings_premium': 'mode_premium',
};

/// The asset path of an illustration name: painted `.webp` art when it
/// exists, otherwise the original `.png`.
String illustrationPath(String art) {
  final painted = _paintedArt[art];
  if (painted != null) return 'assets/illustrations/$painted.webp';
  if (art.startsWith('mode_') || art.startsWith('scene_')) {
    return 'assets/illustrations/$art.webp';
  }
  return 'assets/illustrations/$art.png';
}
