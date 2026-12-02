import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/core_l10n.dart';
import 'package:cycle_app/core/design_system/glass.dart';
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
    this.placeholder,
    this.sheetTitle,
    this.rangeLength = 1,
  });

  final DateTime? value;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onChanged;

  /// Defaults to "Choose a date" in the app language.
  final String? placeholder;
  final String? sheetTitle;

  /// Days tinted after the chosen one (period preview).
  final int rangeLength;

  Future<void> _open(BuildContext context) async {
    DateTime? picked = value;
    await g.showGlassSheet<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  sheetTitle ?? coreL10n(context).coreChooseDate,
                  textAlign: TextAlign.center,
                  style: AppText.hero.copyWith(fontSize: 22),
                ),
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
                  label: coreL10n(context).commonDone,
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
    final l = coreL10n(context);
    final hint = placeholder ?? l.coreChooseDate;
    final text = value == null ? hint : DateFormat.yMMMd().format(value!);
    return LumaPressable(
      onPressed: () => _open(context),
      semanticLabel: value == null ? hint : l.coreDateChange(text),
      child: LumaGlass(
        borderRadius: AppRadii.pillBorder,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          height: 58,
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
              Icon(
                PhosphorIconsRegular.caretRight,
                size: 18,
                color: AppColors.plumSoft,
              ),
            ],
          ),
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
    this.unit,
  });

  final int value;
  final int min;
  final int max;

  /// Defaults to "days" (plural-aware) in the app language.
  final String? unit;
  final String semanticLabel;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return LumaGlass(
      borderRadius: const BorderRadius.all(Radius.circular(26)),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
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
                Text(
                  unit ?? coreL10n(context).coreDaysUnit(value),
                  style: AppText.hero.copyWith(fontSize: 22),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          const SizedBox(height: AppSpacing.md),
          g.GlassSlider(
            value: (value - min) / (max - min),
            activeColor: AppColors.primary,
            trackColor: const Color(0x337A2E52),
            semanticLabel: semanticLabel,
            semanticStep: 1 / (max - min),
            onChanged: (v) {
              final next = (min + v * (max - min)).round();
              if (next != value) {
                HapticFeedback.selectionClick();
                onChanged(next);
              }
            },
          ),
          const SizedBox(height: AppSpacing.sm),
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
      child: LumaGlass(
        borderRadius: const BorderRadius.all(Radius.circular(24)),
        padding: const EdgeInsetsDirectional.only(start: 20, end: 14),
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              Expanded(child: Text(label, style: AppText.label)),
              g.GlassSwitch(
                value: value,
                activeColor: AppColors.primary,
                semanticLabel: label,
                onChanged: (v) {
                  HapticFeedback.selectionClick();
                  onChanged(v);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
