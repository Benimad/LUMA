// The 8 onboarding screens of design/reference_onboarding_v5.png.
// Bodies only: the flow adds the top bar, the button, "Skip for now" and the
// page dots.

import 'package:flutter/material.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';
import 'package:cycle_app/features/onboarding/presentation/steps/reference_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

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
    final l = context.l10n;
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
              'Petaly',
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
            l.onbWelcomeTagline,
            textAlign: TextAlign.center,
            style: AppText.display.copyWith(
              fontSize: 26,
              height: 1.22,
              letterSpacing: -0.4,
              fontWeight: FontWeight.w500,
              color: RefColors.title,
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 3,
          child: Text(
            l.onbWelcomeSubtitle,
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
    final l = context.l10n;
    return _StepBody(
      children: [
        const RefArt('ref_calendar', height: 190),
        const SizedBox(height: 14),
        RefHeader(title: l.onbLastTitle, subtitle: l.onbLastSubtitle),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: LumaDateField(
            value: value,
            firstDate: addDays(today, -365),
            lastDate: today,
            rangeLength: periodLength,
            placeholder: l.onbLastPlaceholder,
            sheetTitle: l.onbLastSheetTitle,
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
        RefHeader(
          title: context.l10n.onbCycleLengthTitle,
          subtitle: context.l10n.onbCycleLengthSubtitle,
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

  /// Two-line card label for a stored goal.
  static String _label(AppLocalizations l, String goal) => switch (goal) {
    HealthGoals.track => l.onbGoalTrack,
    HealthGoals.symptoms => l.onbGoalSymptoms,
    HealthGoals.learn => l.onbGoalLearn,
    HealthGoals.pregnancy => l.onbGoalPregnancy,
    _ => healthGoalLabel(l, goal),
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget card(String goal) => RefOptionCard(
      label: _label(l, goal),
      art: _art[goal]!,
      selected: selected.contains(goal),
      onTap: () => onToggle(goal),
    );
    return _StepBody(
      children: [
        const RefArt('ref_leaves', height: 96),
        const SizedBox(height: 10),
        RefHeader(title: l.onbGoalsTitle, subtitle: l.onbGoalsSubtitle),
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
    final l = context.l10n;
    return _StepBody(
      children: [
        const RefArt('ref_bell', height: 180, motion: ArtMotion.swing),
        const SizedBox(height: 14),
        RefHeader(title: l.onbRemindersTitle, subtitle: l.onbRemindersSubtitle),
        const SizedBox(height: 24),
        StaggerIn(
          index: 3,
          child: RefToggleCard(
            label: l.onbRemindersToggle,
            value: value,
            onChanged: onChanged,
          ),
        ),
        const SizedBox(height: 22),
        StaggerIn(
          index: 4,
          child: Text(
            l.onbRemindersFooter,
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

  /// Two-line card label for a stored focus.
  static String _label(AppLocalizations l, String focus) => switch (focus) {
    FocusArea.cycle => l.onbFocusCycle,
    FocusArea.symptoms => l.onbFocusSymptoms,
    FocusArea.pregnancy => l.onbFocusPregnancy,
    _ => focusLabel(l, focus),
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return _StepBody(
      children: [
        const RefArt('ref_flower', height: 180),
        const SizedBox(height: 14),
        RefHeader(title: l.onbFocusTitle, subtitle: l.onbFocusSubtitle),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: Row(
            children: [
              for (var i = 0; i < FocusArea.all.length; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: RefOptionCard(
                    label: _label(l, FocusArea.all[i]),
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
    final l = context.l10n;
    return _StepBody(
      children: [
        const RefArt('ref_robot', height: 186),
        const SizedBox(height: 12),
        RefHeader(title: l.onbAssistantTitle, subtitle: l.onbAssistantSubtitle),
        const SizedBox(height: 22),
        StaggerIn(
          index: 3,
          child: RefAskBubble(questions: [l.onbAskTired, l.onbAskNormal]),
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
    final l = context.l10n;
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
              l.onbAllSetTitle,
              style: RefText.title.copyWith(fontSize: 32),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 12),
        StaggerIn(
          index: 2,
          child: Text(
            l.onbAllSetBody,
            textAlign: TextAlign.center,
            style: RefText.body.copyWith(
              fontSize: 16.5,
              color: RefColors.title,
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ExcludeSemantics(
              child: Image.asset(
                'assets/illustrations/scene_allset.webp',
                width: double.infinity,
                fit: BoxFit.fitWidth,
                alignment: Alignment.bottomCenter,
                filterQuality: FilterQuality.medium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
