import 'package:flutter/widgets.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';

/// First screen: a sample petal ring blooms on the wash, with two glass
/// notes floating beside it. Shows the result before asking anything.
class WelcomeStep extends StatelessWidget {
  const WelcomeStep({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final petals = RingPetal.sample();
    final width = MediaQuery.sizeOf(context).width;
    final ring = (width - 2 * AppSpacing.screen - 40).clamp(200.0, 260.0);

    return Stack(
      fit: StackFit.expand,
      children: [
        const AuroraBackground(drift: true),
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
                    const SizedBox(height: AppSpacing.lg),
                    StaggerIn(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const LumaMark(size: 28),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'LUMA',
                            style: AppText.titleSmall.copyWith(
                              letterSpacing: 4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: SizedBox(
                          width: ring + 40,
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
                                      style: AppText.display.copyWith(
                                        fontSize: ring * 0.2,
                                        height: 1.05,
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
                                top: 0,
                                right: -12,
                                child: StaggerIn(
                                  index: 6,
                                  child: GentleFloat(
                                    child: _GlassNote(
                                      icon: PhosphorIconsDuotone.drop,
                                      text: 'Period in ~16 days',
                                    ),
                                  ),
                                ),
                              ),
                              const Positioned(
                                bottom: 0,
                                left: -12,
                                child: StaggerIn(
                                  index: 8,
                                  child: GentleFloat(
                                    phase: 0.5,
                                    child: _GlassNote(
                                      icon: PhosphorIconsDuotone.sparkle,
                                      text: 'Energy often rises now',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    StaggerIn(
                      index: 3,
                      child: Semantics(
                        header: true,
                        child: Text(
                          'Know where you are in your cycle',
                          style: AppText.hero,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    StaggerIn(
                      index: 4,
                      child: Text(
                        'LUMA draws your cycle as a ring of petals, '
                        'estimates what comes next, and explains how you '
                        'feel. Sample shown.',
                        style: AppText.onGlass(AppText.bodySmall),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    StaggerIn(
                      index: 5,
                      child: LumaButton(
                        label: 'Set up my cycle',
                        onPressed: onStart,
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

class _GlassNote extends StatelessWidget {
  const _GlassNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    // Panel tier: the denser fill hides the float shadow under the pill.
    return GlassSurface(
      tier: GlassTier.panel,
      borderRadius: AppRadii.pillBorder,
      padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LumaIconBadge(icon: icon, tint: AppColors.primarySoft, size: 28),
          const SizedBox(width: AppSpacing.sm),
          Text(text, style: AppText.labelSmall),
        ],
      ),
    );
  }
}
