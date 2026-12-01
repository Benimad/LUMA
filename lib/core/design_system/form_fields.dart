import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/luma_button.dart';
import 'package:cycle_app/core/design_system/month_calendar.dart';
import 'package:cycle_app/core/design_system/pressable.dart';
import 'package:cycle_app/core/theme/app_theme.dart';

/// Frosted white surface used by onboarding fields (DESIGN.md 13).
ShapeDecoration lumaFrost({double radius = 22}) => ShapeDecoration(
  color: const Color(0xCCFFFFFF),
  shape: RoundedSuperellipseBorder(
    borderRadius: BorderRadius.all(Radius.circular(radius)),
    side: const BorderSide(color: Color(0xE6FFFFFF)),
  ),
  shadows: const [
    BoxShadow(color: Color(0x147A2E52), blurRadius: 24, offset: Offset(0, 10)),
  ],
);

/// A date shown in a frosted pill (calendar icon, date, chevron). Tapping it
/// opens a sheet with a month calendar and "Done".
class LumaDateField extends StatelessWidget {
  const LumaDateField({
    super.key,
    required this.value,
    required this.firstDate,
    required this.lastDate,
    required this.onChanged,
    this.placeholder = 'Choose a date',
    this.sheetTitle = 'Choose a date',
    this.rangeLength = 1,
  });

  final DateTime? value;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onChanged;
  final String placeholder;
  final String sheetTitle;

  /// Days tinted after the chosen one (period preview).
  final int rangeLength;

  Future<void> _open(BuildContext context) async {
    DateTime? picked = value;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedSuperellipseBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: AppColors.outline,
                    borderRadius: AppRadii.pillBorder,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(sheetTitle, style: AppText.hero.copyWith(fontSize: 22)),
                const SizedBox(height: AppSpacing.lg),
                LumaMonthCalendar(
                  firstDate: firstDate,
                  lastDate: lastDate,
                  selected: picked,
                  rangeLength: rangeLength,
                  onSelected: (d) => setSheet(() => picked = d),
                ),
                const SizedBox(height: AppSpacing.lg),
                LumaButton(
                  label: 'Done',
                  arrow: false,
                  onPressed: picked == null
                      ? null
                      : () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked != null && picked != value) onChanged(picked!);
  }

  @override
  Widget build(BuildContext context) {
    final text = value == null
        ? placeholder
        : DateFormat.yMMMd().format(value!);
    return LumaPressable(
      onPressed: () => _open(context),
      semanticLabel: value == null ? placeholder : 'Date, $text. Change',
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: lumaFrost(radius: 30),
        child: Row(
          children: [
            const Icon(
              PhosphorIconsRegular.calendarBlank,
              size: 22,
              color: AppColors.wine,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                text,
                style: AppText.label.copyWith(
                  fontSize: 17,
                  color: value == null ? AppColors.plumMuted : AppColors.plum,
                ),
              ),
            ),
            const Icon(
              PhosphorIconsRegular.caretRight,
              size: 18,
              color: AppColors.plumSoft,
            ),
          ],
        ),
      ),
    );
  }
}

/// A frosted card with a big "28 days" and a wine slider with its range
/// labels underneath.
class LumaSliderCard extends StatelessWidget {
  const LumaSliderCard({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    required this.semanticLabel,
    this.unit = 'days',
  });

  final int value;
  final int min;
  final int max;
  final String unit;
  final String semanticLabel;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
      decoration: lumaFrost(radius: 26),
      child: Column(
        children: [
          ExcludeSemantics(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('$value', style: AppText.bigNumber.copyWith(fontSize: 34)),
                const SizedBox(width: 6),
                Text(unit, style: AppText.hero.copyWith(fontSize: 22)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 6,
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: const Color(0xFFF2D3DE),
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withValues(alpha: 0.12),
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 13,
                elevation: 3,
              ),
              showValueIndicator: ShowValueIndicator.never,
            ),
            child: Slider(
              value: value.toDouble(),
              min: min.toDouble(),
              max: max.toDouble(),
              divisions: max - min,
              semanticFormatterCallback: (v) => '${v.round()} $unit',
              label: semanticLabel,
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
          ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$min', style: AppText.labelSmall),
                  Text('$max', style: AppText.labelSmall),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A frosted row with a label and a wine switch.
class LumaSwitchCard extends StatelessWidget {
  const LumaSwitchCard({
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
        height: 68,
        padding: const EdgeInsets.only(left: 20, right: 14),
        decoration: lumaFrost(),
        child: Row(
          children: [
            Expanded(child: Text(label, style: AppText.label)),
            Switch.adaptive(
              value: value,
              activeTrackColor: AppColors.primary,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
