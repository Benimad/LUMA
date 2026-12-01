import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';

/// Title + hint at the top of every question, rising in.
class StepHeader extends StatelessWidget {
  const StepHeader({super.key, required this.title, this.hint});

  final String title;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaggerIn(
          child: Semantics(
            header: true,
            child: Text(title, style: AppText.hero),
          ),
        ),
        if (hint != null) ...[
          const SizedBox(height: AppSpacing.sm),
          StaggerIn(index: 1, child: Text(hint!, style: AppText.lead)),
        ],
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}

/// A list of [children] that rise in one after the other, under a header.
class StepList extends StatelessWidget {
  const StepList({super.key, required this.children, this.gap = 10});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++)
          Padding(
            padding: EdgeInsets.only(bottom: gap),
            child: StaggerIn(index: i + 2, child: children[i]),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Privacy
// ---------------------------------------------------------------------------

class PrivacyStep extends StatelessWidget {
  const PrivacyStep({super.key, required this.agreed, required this.onAgree});

  final bool agreed;
  final ValueChanged<bool> onAgree;

  @override
  Widget build(BuildContext context) {
    Widget row(IconData icon, Color tint, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LumaIconBadge(icon: icon, tint: tint, size: 40),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 9),
            child: Text(text, style: AppText.body),
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StaggerIn(
          child: LumaIconBadge(
            icon: PhosphorIconsDuotone.shieldCheck,
            tint: AppColors.primarySoft,
            size: 72,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const StepHeader(title: 'Your data, your phone'),
        StepList(
          gap: AppSpacing.lg,
          children: [
            row(
              PhosphorIconsDuotone.lockSimple,
              AppColors.peach,
              'Your entries are saved only on this phone.',
            ),
            row(
              PhosphorIconsDuotone.eyeSlash,
              AppColors.phaseFertile,
              "Nothing is shared unless you ask the assistant a question, "
              "and we'll ask you first.",
            ),
            row(
              PhosphorIconsDuotone.trash,
              AppColors.phaseLuteal,
              'You can delete everything at any time in Settings.',
            ),
            const SizedBox(height: AppSpacing.sm),
            LumaChoiceTile(
              label: 'I understand',
              subtitle:
                  'Predictions are estimates, not medical advice or '
                  'a method of contraception.',
              selected: agreed,
              multi: true,
              onTap: () => onAgree(!agreed),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Name
// ---------------------------------------------------------------------------

class NameStep extends StatelessWidget {
  const NameStep({
    super.key,
    required this.controller,
    required this.onSubmitted,
  });

  final TextEditingController controller;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    const shape = RoundedSuperellipseBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadii.tile + 2)),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeader(
          title: 'What should we call you?',
          hint: 'Optional. Your name only appears inside the app.',
        ),
        StaggerIn(
          index: 2,
          child: DecoratedBox(
            decoration: const ShapeDecoration(
              color: AppColors.surface,
              shape: shape,
            ),
            child: TextField(
              controller: controller,
              maxLength: 40,
              autofocus: false,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmitted(),
              style: AppText.title,
              cursorColor: AppColors.primary,
              decoration: const InputDecoration(
                hintText: 'First name or nickname',
                counterText: '',
                filled: false,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.cardPadding,
                  vertical: 18,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.tile + 2),
                  ),
                  borderSide: BorderSide(color: AppColors.hairline),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.tile + 2),
                  ),
                  borderSide: BorderSide(color: AppColors.hairline),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(AppRadii.tile + 2),
                  ),
                  borderSide: BorderSide(color: AppColors.primary, width: 1.5),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Goal (2 x 2 grid)
// ---------------------------------------------------------------------------

class GoalStep extends StatelessWidget {
  const GoalStep({super.key, required this.goal, required this.onSelect});

  final String? goal;
  final ValueChanged<String> onSelect;

  static const _options = [
    (
      Goals.track,
      'Track my cycle',
      'Periods and estimates',
      PhosphorIconsDuotone.calendarHeart,
      AppColors.peach,
    ),
    (
      Goals.body,
      'Understand my body',
      'Energy, moods and symptoms',
      PhosphorIconsDuotone.sparkle,
      AppColors.phaseFollicular,
    ),
    (
      Goals.trying,
      'Trying to conceive',
      'Fertile window estimates',
      PhosphorIconsDuotone.flowerLotus,
      AppColors.phaseFertile,
    ),
    (
      Goals.pregnancy,
      'Follow my pregnancy',
      'A calm weekly journal',
      PhosphorIconsDuotone.baby,
      AppColors.phaseLuteal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final (value, label, sub, icon, tint) in _options)
        LumaChoiceCard(
          label: label,
          subtitle: sub,
          icon: icon,
          tint: tint,
          selected: goal == value,
          onTap: () => onSelect(value),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeader(
          title: 'What brings you to LUMA?',
          hint: 'Pick the one that fits best. You can change it later.',
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final single =
                constraints.maxWidth < 300 ||
                MediaQuery.textScalerOf(context).scale(14) > 20;
            if (single) return StepList(children: cards);
            Widget pair(int a) => IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: StaggerIn(index: a + 2, child: cards[a]),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: StaggerIn(index: a + 3, child: cards[a + 1]),
                  ),
                ],
              ),
            );
            return Column(
              children: [
                pair(0),
                const SizedBox(height: AppSpacing.md),
                pair(2),
              ],
            );
          },
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Single-choice lists (trying questions, regularity)
// ---------------------------------------------------------------------------

typedef Choice = ({
  String value,
  String? subtitle,
  String? detail,
  IconData? icon,
  Color tint,
});

Choice choice(
  String value, {
  String? subtitle,
  String? detail,
  IconData? icon,
  Color tint = AppColors.peach,
}) =>
    (value: value, subtitle: subtitle, detail: detail, icon: icon, tint: tint);

class ChoiceStep extends StatelessWidget {
  const ChoiceStep({
    super.key,
    required this.title,
    required this.choices,
    required this.selected,
    required this.onSelect,
    this.hint,
  });

  final String title;
  final String? hint;
  final List<Choice> choices;
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StepHeader(title: title, hint: hint),
        StepList(
          children: [
            for (final c in choices)
              LumaChoiceTile(
                label: c.value,
                subtitle: c.subtitle,
                detail: c.detail,
                icon: c.icon,
                tint: c.tint,
                selected: selected == c.value,
                onTap: () => onSelect(c.value),
              ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Dates
// ---------------------------------------------------------------------------

class LastPeriodStep extends StatelessWidget {
  const LastPeriodStep({
    super.key,
    required this.start,
    required this.periodLength,
    required this.onSelect,
  });

  final DateTime? start;
  final int periodLength;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeader(
          title: 'When did your last period start?',
          hint: 'An approximate date is fine.',
        ),
        StepList(
          children: [
            _CalendarCard(
              child: LumaMonthCalendar(
                firstDate: addDays(today, -365),
                lastDate: today,
                selected: start,
                rangeLength: periodLength,
                onSelected: onSelect,
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                start == null
                    ? 'Tap the first day of your last period.'
                    : 'Started ${DateFormat.MMMEd().format(start!)}. '
                          'We drew a $periodLength-day period; you can '
                          'change its length next.',
                key: ValueKey(start),
                style: AppText.bodySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DueDateStep extends StatelessWidget {
  const DueDateStep({super.key, required this.dueDate, required this.onSelect});

  final DateTime? dueDate;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StepHeader(
          title: 'When is your due date?',
          hint: 'The date your doctor or midwife gave you. You can skip this.',
        ),
        StepList(
          children: [
            _CalendarCard(
              child: LumaMonthCalendar(
                firstDate: addDays(today, -35),
                lastDate: addDays(today, 310),
                selected: dueDate,
                onSelected: onSelect,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const ShapeDecoration(
        color: AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadii.cardBorder,
          side: BorderSide(color: AppColors.hairline),
        ),
      ),
      child: child,
    );
  }
}

// ---------------------------------------------------------------------------
// Lengths (wheels)
// ---------------------------------------------------------------------------

class LengthStep extends StatelessWidget {
  const LengthStep({
    super.key,
    required this.label,
    required this.title,
    required this.hint,
    required this.min,
    required this.max,
    required this.value,
    required this.onChanged,
  });

  /// Eyebrow on the picker card, in capitals.
  final String label;
  final String title;
  final String hint;
  final int min;
  final int max;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StepHeader(title: title, hint: hint),
        StepList(
          children: [
            LumaRulerPicker(
              label: label,
              min: min,
              max: max,
              value: value,
              unit: 'days',
              onChanged: onChanged,
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// How do you feel today
// ---------------------------------------------------------------------------

class FeelStep extends StatelessWidget {
  const FeelStep({
    super.key,
    required this.name,
    required this.symptoms,
    required this.onToggle,
    required this.onFeelGood,
  });

  final String name;
  final Set<String> symptoms;
  final ValueChanged<String> onToggle;
  final VoidCallback onFeelGood;

  static const _icons = <String, (IconData, Color)>{
    'Cramps': (PhosphorIconsDuotone.lightning, AppColors.peach),
    'Headache': (PhosphorIconsDuotone.brain, AppColors.phaseFertile),
    'Bloating': (PhosphorIconsDuotone.balloon, AppColors.phaseFollicular),
    'Fatigue': (PhosphorIconsDuotone.batteryLow, AppColors.phaseLuteal),
    'Acne': (PhosphorIconsDuotone.sparkle, AppColors.peach),
    'Back pain': (PhosphorIconsDuotone.bandaids, AppColors.phaseFertile),
    'Nausea': (PhosphorIconsDuotone.spiral, AppColors.phaseLuteal),
    'Cravings': (PhosphorIconsDuotone.cookie, AppColors.phaseFollicular),
  };

  @override
  Widget build(BuildContext context) {
    final first = name.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StepHeader(
          title: first.isEmpty
              ? 'How do you feel today?'
              : '$first, how do you feel today?',
          hint: 'Pick any. This becomes your first log.',
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns =
                constraints.maxWidth < 300 ||
                    MediaQuery.textScalerOf(context).scale(14) > 20
                ? 1
                : 2;
            final width =
                (constraints.maxWidth - AppSpacing.md * (columns - 1)) /
                columns;
            var i = 0;
            return Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                for (final s in symptomList)
                  SizedBox(
                    width: width,
                    child: StaggerIn(
                      index: 2 + (i++ ~/ columns),
                      child: LumaChoiceCard(
                        compact: true,
                        multi: true,
                        label: s,
                        icon: _icons[s]?.$1 ?? PhosphorIconsDuotone.sparkle,
                        tint: _icons[s]?.$2 ?? AppColors.peach,
                        selected: symptoms.contains(s),
                        onTap: () => onToggle(s),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.md),
        StaggerIn(
          index: 5,
          child: LumaChoiceTile(
            label: 'I feel good today',
            icon: PhosphorIconsDuotone.smiley,
            tint: AppColors.phaseLuteal,
            selected: false,
            onTap: onFeelGood,
          ),
        ),
      ],
    );
  }
}
