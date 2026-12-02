import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/theme/phase_copy.dart' show l10nOf;
import 'package:cycle_app/l10n/l10n.dart' show AppLocalizations;
import 'package:cycle_app/core/widgets/luma_widgets.dart';

typedef _Idea = ({String title, String steps});

// Plan ideas, by energy level. Text: lib/l10n/parts/today.json
// (`todayIdea…Title` / `todayIdea…Steps`).
List<List<_Idea>> _moves(AppLocalizations l) => [
  [
    (title: l.todayIdeaMoveStrollTitle, steps: l.todayIdeaMoveStrollSteps),
    (title: l.todayIdeaMoveChairTitle, steps: l.todayIdeaMoveChairSteps),
  ],
  [
    (title: l.todayIdeaMoveLoopTitle, steps: l.todayIdeaMoveLoopSteps),
    (title: l.todayIdeaMoveStretchTitle, steps: l.todayIdeaMoveStretchSteps),
  ],
  [
    (title: l.todayIdeaMoveBriskTitle, steps: l.todayIdeaMoveBriskSteps),
    (title: l.todayIdeaMoveCircuitTitle, steps: l.todayIdeaMoveCircuitSteps),
  ],
];

/// Vegan meals first, then vegetarian, then the rest (see the `take` below).
List<_Idea> _meals(AppLocalizations l) => [
  (title: l.todayIdeaMealChickpeaTitle, steps: l.todayIdeaMealChickpeaSteps),
  (title: l.todayIdeaMealOatsTitle, steps: l.todayIdeaMealOatsSteps),
  (title: l.todayIdeaMealLentilTitle, steps: l.todayIdeaMealLentilSteps),
  (title: l.todayIdeaMealAvocadoTitle, steps: l.todayIdeaMealAvocadoSteps),
  (title: l.todayIdeaMealYogurtTitle, steps: l.todayIdeaMealYogurtSteps),
  (title: l.todayIdeaMealTunaTitle, steps: l.todayIdeaMealTunaSteps),
];

List<_Idea> _care(AppLocalizations l) => [
  (title: l.todayIdeaCareOutsideTitle, steps: l.todayIdeaCareOutsideSteps),
  (title: l.todayIdeaCareEveningTitle, steps: l.todayIdeaCareEveningSteps),
  (title: l.todayIdeaCarePauseTitle, steps: l.todayIdeaCarePauseSteps),
];

class DailyPlan extends StatelessWidget {
  const DailyPlan({super.key, required this.state, required this.date});
  final AppState state;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final energy = state.energyFor(date);
    final care = _care(l);
    final meals = _meals(l).take(switch (state.foodStyle) {
      'Vegan' => 4,
      'Vegetarian' => 5,
      _ => 6,
    }).toList();
    final day = DateTime.utc(
      date.year,
      date.month,
      date.day,
    ).difference(DateTime.utc(2020)).inDays;
    int index(String key, int length) =>
        (day + state.planSwap(date, key)) % length;
    final first = 2 * index('meal1', (meals.length + 1) ~/ 2);
    final second = 1 + 2 * index('meal2', meals.length ~/ 2);
    final defaultEnergy = switch (state.engine.phase(date)) {
      Phase.menstruation => 1,
      Phase.follicular || Phase.ovulation => 3,
      _ => 2,
    };
    final moves = _moves(l)[(energy ?? defaultEnergy) - 1];
    final rows = [
      (
        'move',
        l.todayPlanMove(state.moveMinutes),
        PhosphorIconsRegular.personSimpleWalk,
        moves[index('move', moves.length)],
      ),
      ('meal1', l.todayPlanMeal, PhosphorIconsRegular.forkKnife, meals[first]),
      ('meal2', l.todayPlanMeal, PhosphorIconsRegular.forkKnife, meals[second]),
      (
        'care',
        l.todayPlanCare,
        PhosphorIconsRegular.flowerLotus,
        care[index('care', care.length)],
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l.todayPlanTitle, style: AppText.headline),
        const SizedBox(height: AppSpacing.md),
        LumaCard(
          highlighted: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.todayPlanEnergyQ, style: AppText.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final (id, label) in [
                    (1, l.todayPlanLow),
                    (2, l.todayPlanSteady),
                    (3, l.todayPlanHigh),
                  ])
                    ChoiceChip(
                      label: Text(label),
                      selected: energy == id,
                      onSelected: (_) => state.setEnergy(date, id),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        LumaCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (id, label, icon, idea) in rows) ...[
                if (id != 'move')
                  const Divider(height: 1, color: AppColors.hairline),
                ListTile(
                  leading: Icon(
                    state.planDone(date, id)
                        ? PhosphorIconsRegular.checkCircle
                        : icon,
                    color: state.planDone(date, id)
                        ? AppColors.success
                        : AppColors.iris,
                  ),
                  title: Text(idea.title, style: AppText.titleSmall),
                  subtitle: Text(label, style: AppText.bodySmall),
                  trailing: IconButton(
                    tooltip: l.todayPlanSwap(idea.title),
                    icon: const Icon(PhosphorIconsRegular.arrowsHorizontal),
                    onPressed: () => state.swapPlan(date, id),
                  ),
                  onTap: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    showDragHandle: true,
                    builder: (ctx) => SafeArea(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.card),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(label, style: AppText.label),
                            const SizedBox(height: AppSpacing.sm),
                            Text(idea.title, style: AppText.headline),
                            const SizedBox(height: AppSpacing.md),
                            Text(idea.steps, style: AppText.body),
                            if (id == 'move') ...[
                              const SizedBox(height: AppSpacing.md),
                              Text(l.todayPlanStop, style: AppText.bodySmall),
                            ],
                            const SizedBox(height: AppSpacing.xl),
                            FilledButton(
                              onPressed: () {
                                state.togglePlanDone(date, id);
                                Navigator.pop(ctx);
                              },
                              child: Text(
                                state.planDone(date, id)
                                    ? l.todayPlanUndone
                                    : l.todayPlanDone,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
