import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/core/design_system/core_l10n.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/design_system/glass.dart';
import 'package:cycle_app/core/design_system/luma_icon.dart';
import 'package:cycle_app/core/design_system/pressable.dart';

/// Thin rounded progress bar that glides between values.
class LumaProgressBar extends StatelessWidget {
  const LumaProgressBar({super.key, required this.value});

  /// 0 to 1.
  final double value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: coreL10n(context).coreProgress,
      value: '${(value * 100).round()}%',
      child: ClipRRect(
        borderRadius: AppRadii.pillBorder,
        child: SizedBox(
          height: 6,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: AppColors.hairline),
              TweenAnimationBuilder<double>(
                tween: Tween(end: value.clamp(0.0, 1.0)),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => FractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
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
      ),
    );
  }
}

/// 44px round icon button (back, close): a clear Liquid Glass disc.
class LumaIconButton extends StatelessWidget {
  const LumaIconButton({
    super.key,
    this.icon,
    this.ix,
    required this.semanticLabel,
    required this.onPressed,
  }) : assert(icon != null || ix != null);

  final IconData? icon;

  /// SVG icon (Iconsax); wins over [icon] while screens move over.
  final Ix? ix;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return LumaPressable(
      onPressed: onPressed,
      pressedScale: 0.92,
      semanticLabel: semanticLabel,
      child: SizedBox.square(
        dimension: 44,
        child: LumaGlass(
          tier: LumaGlassTier.clear,
          borderRadius: AppRadii.pillBorder,
          child: Center(
            child: ix != null
                ? LumaIcon(ix!, size: 20, color: AppColors.wine)
                : Icon(icon, size: 20, color: AppColors.wine),
          ),
        ),
      ),
    );
  }
}

/// iOS wheel for a whole number, with a peach band behind the value and a
/// tick on every change.
class LumaNumberWheel extends StatefulWidget {
  const LumaNumberWheel({
    super.key,
    required this.min,
    required this.max,
    required this.value,
    required this.onChanged,
    required this.unit,
    this.semanticLabel,
  });

  final int min;
  final int max;
  final int value;
  final ValueChanged<int> onChanged;

  /// "days"
  final String unit;
  final String? semanticLabel;

  @override
  State<LumaNumberWheel> createState() => _LumaNumberWheelState();
}

class _LumaNumberWheelState extends State<LumaNumberWheel> {
  late final FixedExtentScrollController _controller =
      FixedExtentScrollController(initialItem: widget.value - widget.min);

  @override
  void didUpdateWidget(LumaNumberWheel old) {
    super.didUpdateWidget(old);
    final item = widget.value - widget.min;
    if (_controller.hasClients && _controller.selectedItem != item) {
      _controller.animateToItem(
        item,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.max - widget.min + 1;
    return Semantics(
      label: widget.semanticLabel,
      value: '${widget.value} ${widget.unit}',
      increasedValue: widget.value < widget.max
          ? '${widget.value + 1} ${widget.unit}'
          : null,
      decreasedValue: widget.value > widget.min
          ? '${widget.value - 1} ${widget.unit}'
          : null,
      onIncrease: widget.value < widget.max
          ? () => widget.onChanged(widget.value + 1)
          : null,
      onDecrease: widget.value > widget.min
          ? () => widget.onChanged(widget.value - 1)
          : null,
      child: ExcludeSemantics(
        child: SizedBox(
          height: 216,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // The band sits behind the wheel (CupertinoPicker's own overlay
              // paints on top of the text and greys it out).
              Container(
                height: 52,
                margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                decoration: const ShapeDecoration(
                  color: AppColors.peach,
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppRadii.tile),
                    ),
                  ),
                ),
              ),
              _picker(count),
            ],
          ),
        ),
      ),
    );
  }

  Widget _picker(int count) => CupertinoPicker(
    scrollController: _controller,
    itemExtent: 52,
    diameterRatio: 1.4,
    squeeze: 1.05,
    useMagnifier: true,
    magnification: 1.12,
    backgroundColor: const Color(0x00000000),
    selectionOverlay: const SizedBox.shrink(),
    onSelectedItemChanged: (i) {
      HapticFeedback.selectionClick();
      widget.onChanged(widget.min + i);
    },
    children: [
      for (var i = 0; i < count; i++)
        Center(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${widget.min + i}',
                  style: AppText.stat.copyWith(fontSize: 28),
                ),
                TextSpan(text: '  ${widget.unit}', style: AppText.bodySmall),
              ],
            ),
          ),
        ),
    ],
  );
}
