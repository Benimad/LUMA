import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

/// Page dots under the primary button (DESIGN.md 13): the current one is a
/// short wine pill, the others small faded dots.
class LumaPageDots extends StatelessWidget {
  const LumaPageDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Step ${index + 1} of $count',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < count; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 3.5),
                width: i == index ? 18 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: i == index
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0.22),
                  borderRadius: AppRadii.pillBorder,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One pill per section (design/DESIGN.md 11). Sections before [current] are
/// full, the current one fills to [fraction], later ones are empty.
class LumaSegmentedProgress extends StatelessWidget {
  const LumaSegmentedProgress({
    super.key,
    required this.segments,
    required this.current,
    required this.fraction,
    this.semanticLabel,
  });

  final int segments;
  final int current;

  /// 0..1 progress inside the current section.
  final double fraction;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel ?? 'Progress',
      value: 'Part ${current + 1} of $segments',
      child: ExcludeSemantics(
        child: Row(
          children: [
            for (var i = 0; i < segments; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: _Segment(
                  value: i < current
                      ? 1
                      : i == current
                      ? fraction.clamp(0.0, 1.0)
                      : 0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadii.pillBorder,
      child: SizedBox(
        height: 5,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.hairline),
            TweenAnimationBuilder<double>(
              tween: Tween(end: value),
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: v,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: AppRadii.pillBorder,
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
