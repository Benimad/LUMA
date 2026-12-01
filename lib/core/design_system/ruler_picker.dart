import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'package:cycle_app/core/theme/app_theme.dart';

/// A whole number on a horizontal ruler (design/DESIGN.md 11): a white
/// card with an eyebrow, a big number and a ruler that snaps to each tick
/// under a berry needle. Ticks give a selection haptic.
class LumaRulerPicker extends StatefulWidget {
  const LumaRulerPicker({
    super.key,
    required this.label,
    required this.min,
    required this.max,
    required this.value,
    required this.unit,
    required this.onChanged,
  });

  /// Eyebrow, e.g. "PERIOD LENGTH".
  final String label;
  final int min;
  final int max;
  final int value;
  final String unit;
  final ValueChanged<int> onChanged;

  static const spacing = 16.0;

  @override
  State<LumaRulerPicker> createState() => _LumaRulerPickerState();
}

class _LumaRulerPickerState extends State<LumaRulerPicker> {
  late final ScrollController _scroll = ScrollController(
    initialScrollOffset: (widget.value - widget.min) * LumaRulerPicker.spacing,
  );
  late int _shown = widget.value;

  int _valueAt(double offset) =>
      (offset / LumaRulerPicker.spacing).round().clamp(
        0,
        widget.max - widget.min,
      ) +
      widget.min;

  void _onScroll() {
    final v = _valueAt(_scroll.offset);
    if (v != _shown) {
      HapticFeedback.selectionClick();
      setState(() => _shown = v);
      widget.onChanged(v);
    }
  }

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(LumaRulerPicker old) {
    super.didUpdateWidget(old);
    if (widget.value != _shown && _scroll.hasClients) {
      _shown = widget.value;
      _scroll.animateTo(
        (widget.value - widget.min) * LumaRulerPicker.spacing,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _snap() {
    final target =
        (_valueAt(_scroll.offset) - widget.min) * LumaRulerPicker.spacing;
    if ((target - _scroll.offset).abs() > 0.5) {
      Future.microtask(
        () => _scroll.animateTo(
          target,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  void _step(int delta) {
    final v = (_shown + delta).clamp(widget.min, widget.max);
    if (v != _shown) widget.onChanged(v);
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.max - widget.min + 1;
    return Semantics(
      label: widget.label,
      value: '$_shown ${widget.unit}',
      increasedValue: _shown < widget.max
          ? '${_shown + 1} ${widget.unit}'
          : null,
      decreasedValue: _shown > widget.min
          ? '${_shown - 1} ${widget.unit}'
          : null,
      onIncrease: _shown < widget.max ? () => _step(1) : null,
      onDecrease: _shown > widget.min ? () => _step(-1) : null,
      child: ExcludeSemantics(
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            0,
            AppSpacing.xl,
            0,
            AppSpacing.lg,
          ),
          decoration: const ShapeDecoration(
            color: AppColors.surface,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.all(Radius.circular(28)),
              side: BorderSide(color: AppColors.hairline),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x0F2E2530),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(widget.label, style: AppText.eyebrow),
              const SizedBox(height: AppSpacing.md),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text('$_shown', style: AppText.bigNumber),
                  const SizedBox(width: AppSpacing.sm),
                  Text(widget.unit, style: AppText.bodySmall),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                height: 64,
                child: LayoutBuilder(
                  builder: (context, c) {
                    final pad = c.maxWidth / 2;
                    return Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        NotificationListener<ScrollEndNotification>(
                          onNotification: (_) {
                            _snap();
                            return false;
                          },
                          child: ShaderMask(
                            shaderCallback: (r) => const LinearGradient(
                              colors: [
                                Color(0x00000000),
                                Color(0xFF000000),
                                Color(0xFF000000),
                                Color(0x00000000),
                              ],
                              stops: [0, 0.2, 0.8, 1],
                            ).createShader(r),
                            blendMode: BlendMode.dstIn,
                            child: ListView.builder(
                              controller: _scroll,
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(
                                horizontal: pad - LumaRulerPicker.spacing / 2,
                              ),
                              itemExtent: LumaRulerPicker.spacing,
                              itemCount: count,
                              itemBuilder: (context, i) =>
                                  _Tick(value: widget.min + i),
                            ),
                          ),
                        ),
                        IgnorePointer(
                          child: Container(
                            width: 3,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: AppRadii.pillBorder,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tick extends StatelessWidget {
  const _Tick({required this.value});

  final int value;

  @override
  Widget build(BuildContext context) {
    final major = value % 5 == 0;
    return Column(
      children: [
        Container(
          width: 1.5,
          height: major ? 28 : 16,
          color: AppColors.plum.withValues(alpha: major ? 0.45 : 0.2),
        ),
        const SizedBox(height: 6),
        if (major)
          SizedBox(
            height: 16,
            child: OverflowBox(
              maxWidth: 40,
              child: Text(
                '$value',
                style: AppText.caption,
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}
