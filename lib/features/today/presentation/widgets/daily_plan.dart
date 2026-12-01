import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:flutter/material.dart';
import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';

typedef _Idea = ({String title, String steps});

const List<List<_Idea>> _moves = [
  [
    (
      title: 'An easy outdoor stroll',
      steps:
          'Choose a flat route. Walk at a relaxed pace, then ease back for the last few minutes.',
    ),
    (
      title: 'Gentle chair mobility',
      steps:
          'Sit comfortably, roll your shoulders and circle your ankles. Alternate slow seated marches with breaks.',
    ),
  ],
  [
    (
      title: 'Your neighborhood loop',
      steps:
          'Start with an easy walk. Pick up the pace until it feels comfortable, then finish slowly.',
    ),
    (
      title: 'A standing stretch break',
      steps:
          'March gently in place. Alternate side reaches and gentle calf stretches, pausing between movements.',
    ),
  ],
  [
    (
      title: 'Brisk walking intervals',
      steps:
          'Walk easily to warm up. Alternate a minute of brisk walking with a minute at an easy pace. Cool down slowly.',
    ),
    (
      title: 'A living-room circuit',
      steps:
          'Warm up with easy marching. Alternate chair sit-to-stands, wall push-ups and side steps, resting between rounds.',
    ),
  ],
];
const _meals = [
  (
    title: 'Lemon chickpea bowl',
    steps:
        'Rinse chickpeas and slice cucumber. Toss with cooked rice, lemon juice and olive oil.',
  ),
  (
    title: 'Peanut butter oats',
    steps:
        'Simmer rolled oats in water until soft. Stir in peanut butter and top with sliced banana.',
  ),
  (
    title: 'Tomato lentil toast',
    steps:
        'Warm cooked lentils with chopped tomatoes. Spoon over toasted bread and add fresh herbs.',
  ),
  (
    title: 'Avocado lime toast',
    steps:
        'Mash avocado with lime juice. Spread onto toast and top with sliced tomatoes.',
  ),
  (
    title: 'Yogurt and berry bowl',
    steps:
        'Spoon plain yogurt into a bowl. Add berries, oats and a sprinkle of cinnamon.',
  ),
  (
    title: 'Tuna and cucumber wrap',
    steps:
        'Mix canned tuna with lemon juice and olive oil. Add sliced cucumber and roll in a tortilla.',
  ),
];
const _care = [
  (
    title: 'A quiet minute outside',
    steps:
        'Step outside or sit by a window. Notice three sounds around you and let your shoulders relax.',
  ),
  (
    title: 'Set up a restful evening',
    steps:
        'Choose a wind-down time. Set aside something comforting to read and dim a nearby light.',
  ),
  (
    title: 'Pause between tasks',
    steps:
        'Put your phone aside, take a comfortable seat and give yourself a minute before starting your next task.',
  ),
];

class DailyPlan extends StatelessWidget {
  const DailyPlan({super.key, required this.state, required this.date});
  final AppState state;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final energy = state.energyFor(date);
    final meals = _meals.take(switch (state.foodStyle) {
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
    final moves = _moves[(energy ?? defaultEnergy) - 1];
    final rows = [
      (
        'move',
        'Move · ${state.moveMinutes} min',
        PhosphorIconsRegular.personSimpleWalk,
        moves[index('move', moves.length)],
      ),
      ('meal1', 'Meal idea', PhosphorIconsRegular.forkKnife, meals[first]),
      ('meal2', 'Meal idea', PhosphorIconsRegular.forkKnife, meals[second]),
      (
        'care',
        'Self-care',
        PhosphorIconsRegular.flowerLotus,
        _care[index('care', _care.length)],
      ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Your daily plan', style: AppText.headline),
        const SizedBox(height: AppSpacing.md),
        LumaCard(
          highlighted: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How is your energy?', style: AppText.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                children: [
                  for (final (id, label) in [
                    (1, 'Low'),
                    (2, 'Steady'),
                    (3, 'High'),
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
                    tooltip: 'Swap ${idea.title}',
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
                              Text(
                                'Stop if anything hurts.',
                                style: AppText.bodySmall,
                              ),
                            ],
                            const SizedBox(height: AppSpacing.xl),
                            FilledButton(
                              onPressed: () {
                                state.togglePlanDone(date, id);
                                Navigator.pop(ctx);
                              },
                              child: Text(
                                state.planDone(date, id)
                                    ? 'Mark as unfinished'
                                    : 'Mark done',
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
