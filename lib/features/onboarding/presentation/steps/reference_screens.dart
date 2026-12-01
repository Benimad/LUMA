// The 8 onboarding screens of design/reference_onboarding_v5.png.
// Bodies only: the flow adds the top bar, the button, "Skip for now" and the
// page dots.

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';

/// Scrolls when the screen is short; centred art on top.
class _StepBody extends StatelessWidget {
  const _StepBody({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 4, 28, 12),
      child: Column(children: children),
    );
  }
}

// 01 ---------------------------------------------------------------------

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 14),
        const RefArt('ref_logo', height: 58, motion: ArtMotion.pulse),
        const SizedBox(height: 6),
        StaggerIn(
          index: 1,
          child: Semantics(
            header: true,
            child: Text(
              'LUMA',
              style: AppText.display.copyWith(
                fontSize: 52,
                height: 1.05,
                letterSpacing: 5,
                fontWeight: FontWeight.w600,
                color: RefColors.title,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 2,
          child: Text(
            'Know your body.\nLove your journey.',
            textAlign: TextAlign.center,
            style: AppText.display.copyWith(
              fontSize: 25,
              height: 1.22,
              letterSpacing: -0.2,
              fontWeight: FontWeight.w600,
              color: RefColors.title,
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 3,
          child: Text(
            'Track your cycle, understand\nyour health, and feel your best.',
            textAlign: TextAlign.center,
            style: RefText.body.copyWith(fontSize: 16),
          ),
        ),
        const Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: RefArt(
              'ref_woman',
              height: double.infinity,
              feather: false,
              alignment: Alignment.bottomCenter,
              motion: ArtMotion.none,
            ),
          ),
        ),
      ],
    );
  }
}

// 02 ---------------------------------------------------------------------

class LastPeriodScreen extends StatelessWidget {
  const LastPeriodScreen({
    super.key,
    required this.value,
    required this.periodLength,
    required this.onChanged,
  });

  final DateTime? value;
  final int periodLength;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    return _StepBody(
      children: [
        const RefArt('ref_calendar', height: 190),
        const SizedBox(height: 14),
        const RefHeader(
          title: 'When did your\nlast period start?',
          subtitle: 'This helps us predict your next\nperiod accurately.',
        ),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: LumaDateField(
            value: value,
            firstDate: addDays(today, -365),
            lastDate: today,
            rangeLength: periodLength,
            placeholder: 'Choose a date',
            sheetTitle: 'First day of your last period',
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// 03 ---------------------------------------------------------------------

class CycleLengthScreen extends StatelessWidget {
  const CycleLengthScreen({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return _StepBody(
      children: [
        const RefArt('ref_cycle', height: 180),
        const SizedBox(height: 14),
        const RefHeader(
          title: 'How long is\nyour cycle?',
          subtitle: 'On average, a cycle lasts\nbetween 21 and 35 days.',
        ),
        const SizedBox(height: 20),
        StaggerIn(
          index: 3,
          child: RefStepper(
            value: value,
            min: 21,
            max: 45,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// 04 ---------------------------------------------------------------------

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final Set<String> selected;
  final ValueChanged<String> onToggle;

  static const _art = {
    HealthGoals.track: 'ref_goal_track',
    HealthGoals.symptoms: 'ref_goal_symptoms',
    HealthGoals.learn: 'ref_goal_learn',
    HealthGoals.pregnancy: 'ref_goal_pregnancy',
  };

  static const _labels = {
    HealthGoals.track: 'Track my\ncycle',
    HealthGoals.symptoms: 'Understand\nmy symptoms',
    HealthGoals.learn: 'Learn about\nmy health',
    HealthGoals.pregnancy: 'Pregnancy\nplanning',
  };

  @override
  Widget build(BuildContext context) {
    Widget card(String goal) => RefOptionCard(
      label: _labels[goal]!,
      art: _art[goal]!,
      selected: selected.contains(goal),
      onTap: () => onToggle(goal),
    );
    return _StepBody(
      children: [
        const RefArt('ref_leaves', height: 96),
        const SizedBox(height: 10),
        const RefHeader(
          title: 'What are your\nhealth goals?',
          subtitle: 'Choose what matters to you.',
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: card(HealthGoals.track)),
                  const SizedBox(width: 12),
                  Expanded(child: card(HealthGoals.symptoms)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: card(HealthGoals.learn)),
                  const SizedBox(width: 12),
                  Expanded(child: card(HealthGoals.pregnancy)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// 05 ---------------------------------------------------------------------

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return _StepBody(
      children: [
        const RefArt('ref_bell', height: 180, motion: ArtMotion.swing),
        const SizedBox(height: 14),
        const RefHeader(
          title: 'Would you like\ngentle reminders?',
          subtitle: 'Stay informed about your cycle\nand daily wellness.',
        ),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: RefToggleCard(
            label: 'Enable Notifications',
            value: value,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 4,
          child: Text(
            'You can change this anytime\nin settings.',
            textAlign: TextAlign.center,
            style: RefText.body.copyWith(fontSize: 15),
          ),
        ),
      ],
    );
  }
}

// 06 ---------------------------------------------------------------------

class FocusScreen extends StatelessWidget {
  const FocusScreen({super.key, required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  static const _art = {
    FocusArea.cycle: 'ref_focus_cycle',
    FocusArea.symptoms: 'ref_focus_symptoms',
    FocusArea.pregnancy: 'ref_focus_pregnancy',
  };

  static const _labels = {
    FocusArea.cycle: 'Cycle\nTracking',
    FocusArea.symptoms: 'Symptom\nInsights',
    FocusArea.pregnancy: 'Pregnancy\nJourney',
  };

  @override
  Widget build(BuildContext context) {
    return _StepBody(
      children: [
        const RefArt('ref_flower', height: 180),
        const SizedBox(height: 14),
        const RefHeader(
          title: 'What would you\nlike to focus on?',
          subtitle: 'You can always change this later.',
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: Row(
            children: [
              for (var i = 0; i < FocusArea.all.length; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: RefOptionCard(
                    label: _labels[FocusArea.all[i]]!,
                    art: _art[FocusArea.all[i]]!,
                    selected: value == FocusArea.all[i],
                    artSize: 46,
                    height: 128,
                    onTap: () => onChanged(FocusArea.all[i]),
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

// 07 ---------------------------------------------------------------------

class AssistantScreen extends StatelessWidget {
  const AssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _StepBody(
      children: [
        RefArt('ref_robot', height: 186),
        SizedBox(height: 12),
        RefHeader(
          title: 'Your health questions,\nanswered with care.',
          subtitle: 'Get personalized insights\nand trusted information.',
        ),
        SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: RefAskBubble(
            questions: [
              'Why am I feeling tired?',
              'What’s normal during my cycle?',
            ],
          ),
        ),
      ],
    );
  }
}

// 08 ---------------------------------------------------------------------

class AllSetScreen extends StatelessWidget {
  const AllSetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        const SizedBox(
          height: 170,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              PetalBurst(petal: LumaEmoji('blossom', size: 20)),
              RefArt('ref_check', height: 165, motion: ArtMotion.pulse),
            ],
          ),
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 1,
          child: Semantics(
            header: true,
            child: Text(
              'You’re all set!',
              style: RefText.title.copyWith(fontSize: 32),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 2,
          child: Text(
            'Welcome to LUMA.\nLet’s take care of your health\ntogether.',
            textAlign: TextAlign.center,
            style: RefText.body.copyWith(
              fontSize: 16.5,
              color: RefColors.title,
            ),
          ),
        ),
        const Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: RefArt(
              'ref_flowers',
              height: double.infinity,
              feather: false,
              alignment: Alignment.bottomCenter,
              motion: ArtMotion.none,
            ),
          ),
        ),
      ],
    );
  }
}
