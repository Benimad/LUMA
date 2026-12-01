import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';

/// Centred wine title, a soft hint and an optional 3D illustration
/// (DESIGN.md 13).
class StepHeader extends StatelessWidget {
  const StepHeader({super.key, required this.title, this.hint, this.art});

  final String title;
  final String? hint;
  final Widget? art;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          StaggerIn(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: AppText.hero,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          if (hint != null) ...[
            const SizedBox(height: AppSpacing.sm),
            StaggerIn(
              index: 1,
              child: Text(
                hint!,
                style: AppText.lead,
                textAlign: TextAlign.center,
              ),
            ),
          ],
          if (art != null) ...[
            const SizedBox(height: AppSpacing.lg),
            StaggerIn(index: 2, child: art!),
            const SizedBox(height: AppSpacing.md),
          ] else
            const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

/// [children] that rise in one after the other, under a header.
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
            child: StaggerIn(index: i + 3, child: children[i]),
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
    Widget row(String emoji, String text) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LumaEmoji(emoji, size: 34),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(text, style: AppText.body),
          ),
        ),
      ],
    );

    return Column(
      children: [
        const StepHeader(
          title: 'Your data, your phone',
          hint: 'LUMA is private by design.',
          art: LumaArt(
            'shield',
            size: 104,
            pink: true,
            illustration: 'privacy_shield',
          ),
        ),
        StepList(
          gap: AppSpacing.md,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.cardPadding),
              decoration: lumaFrost(),
              child: Column(
                children: [
                  row('locked', 'Your entries are saved only on this phone.'),
                  const SizedBox(height: AppSpacing.md),
                  row(
                    'eyes',
                    "Nothing is shared unless you ask the assistant a "
                        "question, and we'll ask you first.",
                  ),
                  const SizedBox(height: AppSpacing.md),
                  row(
                    'wastebasket',
                    'You can delete everything at any time in Settings.',
                  ),
                ],
              ),
            ),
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
    const radius = BorderRadius.all(Radius.circular(30));
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: c, width: w),
    );
    return Column(
      children: [
        const StepHeader(
          title: 'What should we call you?',
          hint: 'Optional. Your name only appears inside the app.',
          art: LumaArt('hibiscus', size: 104, illustration: 'name_flower'),
        ),
        StaggerIn(
          index: 3,
          child: DecoratedBox(
            decoration: lumaFrost(radius: 30),
            child: TextField(
              controller: controller,
              maxLength: 40,
              textAlign: TextAlign.center,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              onSubmitted: (_) => onSubmitted(),
              style: AppText.label.copyWith(fontSize: 18),
              cursorColor: AppColors.primary,
              decoration: InputDecoration(
                hintText: 'First name or nickname',
                counterText: '',
                filled: false,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                border: border(const Color(0x00000000)),
                enabledBorder: border(const Color(0x00000000)),
                focusedBorder: border(AppColors.primary, 1.5),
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
    (Goals.track, 'Track my cycle', 'calendar', Color(0xFFFBE3EA)),
    (Goals.body, 'Understand my body', 'lotus', Color(0xFFF3E6F6)),
    (Goals.trying, 'Trying to conceive', 'heart', Color(0xFFFCE7EC)),
    (Goals.pregnancy, 'Follow my pregnancy', 'baby', Color(0xFFFDF0E4)),
  ];

  static const _art = {
    Goals.track: 'goal_track',
    Goals.body: 'goal_body',
    Goals.trying: 'goal_trying',
    Goals.pregnancy: 'goal_pregnancy',
  };

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final (value, label, emoji, tint) in _options)
        LumaChoiceCard(
          label: label,
          emoji: emoji,
          illustration: _art[value],
          tint: tint,
          selected: goal == value,
          onTap: () => onSelect(value),
        ),
    ];
    return Column(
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
                    child: StaggerIn(index: a + 3, child: cards[a]),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: StaggerIn(index: a + 4, child: cards[a + 1]),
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
  String? emoji,
  Color tint,
});

Choice choice(
  String value, {
  String? subtitle,
  String? detail,
  String? emoji,
  Color tint = AppColors.peach,
}) => (
  value: value,
  subtitle: subtitle,
  detail: detail,
  emoji: emoji,
  tint: tint,
);

class ChoiceStep extends StatelessWidget {
  const ChoiceStep({
    super.key,
    required this.title,
    required this.choices,
    required this.selected,
    required this.onSelect,
    this.hint,
    this.art,
  });

  final String title;
  final String? hint;
  final Widget? art;
  final List<Choice> choices;
  final String? selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepHeader(title: title, hint: hint, art: art),
        StepList(
          children: [
            for (final c in choices)
              LumaChoiceTile(
                label: c.value,
                subtitle: c.subtitle,
                detail: c.detail,
                emoji: c.emoji,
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
      children: [
        const StepHeader(
          title: 'When did your last period start?',
          hint:
              'This helps us estimate your next one. An approximate date '
              'is fine.',
          art: LumaArt(
            'calendar',
            badge: 'drop',
            pink: true,
            illustration: 'calendar_drop',
          ),
        ),
        StepList(
          children: [
            LumaDateField(
              value: start,
              firstDate: addDays(today, -365),
              lastDate: today,
              rangeLength: periodLength,
              placeholder: 'Choose the first day',
              sheetTitle: 'First day of your last period',
              onChanged: onSelect,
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
      children: [
        const StepHeader(
          title: 'When is your due date?',
          hint: 'The date your doctor or midwife gave you. You can skip this.',
          art: LumaArt('baby', illustration: 'due_date'),
        ),
        StepList(
          children: [
            LumaDateField(
              value: dueDate,
              firstDate: addDays(today, -35),
              lastDate: addDays(today, 310),
              placeholder: 'Choose your due date',
              sheetTitle: 'Your due date',
              onChanged: onSelect,
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Lengths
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
    this.art,
  });

  /// Spoken name of the slider.
  final String label;
  final String title;
  final String hint;
  final int min;
  final int max;
  final int value;
  final ValueChanged<int> onChanged;
  final Widget? art;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepHeader(title: title, hint: hint, art: art),
        StepList(
          children: [
            LumaSliderCard(
              value: value,
              min: min,
              max: max,
              semanticLabel: label,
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

  static const _icons = <String, (String, Color)>{
    'Cramps': ('cramps', Color(0xFFFBE3EA)),
    'Headache': ('headache', Color(0xFFF1E6F7)),
    'Bloating': ('bloating', Color(0xFFFDEDE2)),
    'Fatigue': ('fatigue', Color(0xFFE9F1E7)),
    'Acne': ('acne', Color(0xFFFBE3EA)),
    'Back pain': ('backpain', Color(0xFFF1E6F7)),
    'Nausea': ('nausea', Color(0xFFE9F1E7)),
    'Cravings': ('cravings', Color(0xFFFDEDE2)),
  };

  @override
  Widget build(BuildContext context) {
    final first = name.trim();
    return Column(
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
                ? 2
                : 3;
            final width =
                (constraints.maxWidth - AppSpacing.md * (columns - 1)) /
                columns;
            var i = 0;
            return Wrap(
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.lg,
              children: [
                for (final s in symptomList)
                  SizedBox(
                    width: width,
                    child: StaggerIn(
                      index: 3 + (i++ ~/ columns),
                      child: LumaChoiceCard(
                        compact: true,
                        multi: true,
                        label: s,
                        emoji: _icons[s]?.$1 ?? 'sparkles',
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
        const SizedBox(height: AppSpacing.lg),
        StaggerIn(
          index: 6,
          child: LumaChoiceTile(
            label: 'I feel good today',
            emoji: 'feelgood',
            selected: false,
            onTap: onFeelGood,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Notifications
// ---------------------------------------------------------------------------

class NotificationsStep extends StatelessWidget {
  const NotificationsStep({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const StepHeader(
          title: 'Would you like reminders?',
          hint: 'A nudge before your period and a gentle daily check-in.',
          art: LumaArt(
            'bell',
            pink: true,
            illustration: 'bell',
            motion: ArtMotion.swing,
          ),
        ),
        StepList(
          children: [
            LumaSwitchCard(
              label: 'Turn on reminders',
              value: value,
              onChanged: onChanged,
            ),
            Text(
              "We'll ask your phone for permission when you set your first "
              'reminder. Change this anytime in Settings.',
              style: AppText.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ],
    );
  }
}
