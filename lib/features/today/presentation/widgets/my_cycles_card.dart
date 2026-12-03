// "My cycles" on Today (DESIGN.md 24): the last complete cycle and period
// with a "Normal" / "Outside the usual range" mark, like Flo's card, in
// Petaly's look. Education only: the usual ranges are stated under it.

import 'package:flutter/material.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/features/insights/presentation/insights_screen.dart'
    show measuredPeriods;
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// Usual adult ranges (ACOG): cycle 21–35 days, period 2–7 days.
bool cycleInRange(int days) => days >= 21 && days <= 35;
bool periodInRange(int days) => days >= 2 && days <= 7;

class MyCyclesCard extends StatelessWidget {
  const MyCyclesCard({
    super.key,
    required this.state,
    required this.onSeeAll,
    required this.onLogPast,
  });

  final AppState state;
  final VoidCallback onSeeAll;
  final VoidCallback onLogPast;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lengths = state.engine.cycleLengths;
    final periods = measuredPeriods(state);
    // The current period may still be running: use the one before it.
    final starts = state.engine.starts;
    final done = periods
        .where((p) => starts.isEmpty || p.start.isBefore(starts.last))
        .toList();
    final lastPeriod = done.isEmpty ? null : done.last.days;
    return LumaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.tdMyCycles, style: AppText.titleSmall)),
              if (lengths.isNotEmpty)
                TextButton(onPressed: onSeeAll, child: Text(l.insSeeAll)),
            ],
          ),
          if (lengths.isEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(l.tdCyclesEmpty, style: AppText.body),
            const SizedBox(height: AppSpacing.md),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: LumaButton.secondary(
                label: l.tdLogPast,
                expand: false,
                icon: PhosphorIconsRegular.plus,
                onPressed: onLogPast,
              ),
            ),
          ] else ...[
            _Row(
              label: l.tdPrevCycle,
              days: lengths.last,
              normal: cycleInRange(lengths.last),
            ),
            if (lastPeriod != null) ...[
              const Divider(height: AppSpacing.xl),
              _Row(
                label: l.tdPrevPeriod,
                days: lastPeriod,
                normal: periodInRange(lastPeriod),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            Text(l.tdRangesNote, style: AppText.caption),
          ],
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.days, required this.normal});

  final String label;
  final int days;
  final bool normal;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final mark = normal ? l.tdNormal : l.tdOutside;
    final color = normal ? AppColors.success : AppColors.primary;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppText.bodySmall.copyWith(color: settingsBodyColor),
                ),
                const SizedBox(height: 2),
                Text(
                  l.todayDayCount(days),
                  style: AppText.title.copyWith(color: settingsTitleColor),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  normal
                      ? PhosphorIconsFill.checkCircle
                      : PhosphorIconsFill.info,
                  size: 18,
                  color: color,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    mark.toUpperCase(),
                    style: AppText.labelSmall.copyWith(
                      color: color,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
