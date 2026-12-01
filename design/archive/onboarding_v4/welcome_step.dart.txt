import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

/// First screen (DESIGN.md 13): the LUMA wordmark and promise on the blush
/// backdrop, with a sample petal ring blooming among 3D flowers.
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final petals = RingPetal.sample();
    final width = MediaQuery.sizeOf(context).width;
    final ring = (width - 2 * AppSpacing.screen - 70).clamp(190.0, 240.0);

    return Stack(
      fit: StackFit.expand,
      children: [
        const BlushBackground(),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screen,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.xl),
                    const StaggerIn(child: LumaMark(size: 44)),
                    const SizedBox(height: AppSpacing.sm),
                    StaggerIn(
                      index: 1,
                      child: Semantics(
                        header: true,
                        child: Text(
                          'LUMA',
                          style: AppText.display.copyWith(
                            fontSize: 48,
                            letterSpacing: 6,
                            color: AppColors.wine,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    StaggerIn(
                      index: 2,
                      child: Text(
                        'Know your body.\nLove your journey.',
                        style: AppText.lead.copyWith(fontSize: 18, height: 1.4),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: LumaIllustrations.has('welcome_woman')
                            ? LumaIllustrations.image(
                                'welcome_woman',
                                height: ring + 110,
                              )
                            : SizedBox(
                                width: ring + 90,
                                height: ring + 70,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    PetalRing(
                                      petals: petals,
                                      todayIndex: 11,
                                      size: ring,
                                      haptic: false,
                                      center: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('Day', style: AppText.bodySmall),
                                          Text(
                                            '12',
                                            style: AppText.bigNumber.copyWith(
                                              fontSize: ring * 0.2,
                                            ),
                                          ),
                                          Text(
                                            'Follicular',
                                            style: AppText.labelSmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Positioned(
                                      left: 0,
                                      bottom: 0,
                                      child: GentleFloat(
                                        child: LumaEmoji('tulip', size: 64),
                                      ),
                                    ),
                                    const Positioned(
                                      right: 4,
                                      top: 0,
                                      child: GentleFloat(
                                        phase: 0.4,
                                        child: LumaEmoji('blossom', size: 52),
                                      ),
                                    ),
                                    const Positioned(
                                      right: -6,
                                      bottom: 18,
                                      child: GentleFloat(
                                        phase: 0.7,
                                        child: LumaEmoji('hibiscus', size: 44),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                    StaggerIn(
                      index: 4,
                      child: LumaButton(
                        label: 'Get started',
                        onPressed: onStart,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Your entries stay on this phone.',
                      style: AppText.caption.copyWith(
                        color: AppColors.plumSoft,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
