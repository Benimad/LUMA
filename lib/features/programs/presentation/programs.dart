// 7-day programs (DESIGN.md 36): small daily steps (sleep before the
// period, easing PMS). One step per calendar day; a missed day never resets
// the program. Listed in Advice, followed on Today, detailed on its page.

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/advice/presentation/advice_photo.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

const programIds = ['sleep', 'pms'];

typedef ProgramStep = ({String title, String body});

class ProgramCopy {
  const ProgramCopy({
    required this.name,
    required this.description,
    required this.art,
    required this.steps,
  });

  final String name;
  final String description;
  final String art;
  final List<ProgramStep> steps;
}

ProgramCopy programCopy(AppLocalizations l, String id) => switch (id) {
  'sleep' => ProgramCopy(
    name: l.progSleepName,
    description: l.progSleepDesc,
    art: 'moon',
    steps: [
      (title: l.progSleepD1T, body: l.progSleepD1B),
      (title: l.progSleepD2T, body: l.progSleepD2B),
      (title: l.progSleepD3T, body: l.progSleepD3B),
      (title: l.progSleepD4T, body: l.progSleepD4B),
      (title: l.progSleepD5T, body: l.progSleepD5B),
      (title: l.progSleepD6T, body: l.progSleepD6B),
      (title: l.progSleepD7T, body: l.progSleepD7B),
    ],
  ),
  _ => ProgramCopy(
    name: l.progPmsName,
    description: l.progPmsDesc,
    art: 'herb',
    steps: [
      (title: l.progPmsD1T, body: l.progPmsD1B),
      (title: l.progPmsD2T, body: l.progPmsD2B),
      (title: l.progPmsD3T, body: l.progPmsD3B),
      (title: l.progPmsD4T, body: l.progPmsD4B),
      (title: l.progPmsD5T, body: l.progPmsD5B),
      (title: l.progPmsD6T, body: l.progPmsD6B),
      (title: l.progPmsD7T, body: l.progPmsD7B),
    ],
  ),
};

void openProgram(BuildContext context, AppState state, String id) =>
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => ProgramScreen(state: state, id: id),
      ),
    );

Future<void> _markDone(BuildContext context, AppState s) async {
  final l = context.l10n;
  final toaster = LumaToaster.of(context);
  await s.markProgramDone(dateOnly(DateTime.now()));
  HapticFeedback.mediumImpact();
  toaster.show(s.programComplete ? l.progComplete : l.progDoneToday);
}

/// "7-day programs" in Advice.
class ProgramsSection extends StatelessWidget {
  const ProgramsSection({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.progSection, style: AppText.titleSmall),
        const SizedBox(height: 10),
        for (final id in programIds)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ProgramTile(state: state, id: id),
          ),
      ],
    );
  }
}

class _ProgramTile extends StatelessWidget {
  const _ProgramTile({required this.state, required this.id});

  final AppState state;
  final String id;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = programCopy(l, id);
    final active = state.programId == id;
    return Semantics(
      button: true,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: () => openProgram(context, state, id),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: lumaFrost(radius: 22),
          child: Row(
            children: [
              AdvicePhoto(
                id == 'sleep' ? 'sleep' : 'pms',
                width: 56,
                height: 56,
                radius: 16,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: AppText.label.copyWith(color: settingsTitleColor),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      active
                          ? (state.programComplete
                                ? l.progComplete
                                : l.progDayOf(state.programDayNumber))
                          : p.description,
                      style: AppText.caption.copyWith(
                        color: active ? AppColors.primary : settingsBodyColor,
                        fontWeight: active ? FontWeight.w700 : null,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                PhosphorIconsRegular.caretRight,
                size: 16,
                color: settingsBodyColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Today's step of the program in progress (on Today).
class ProgramTodayCard extends StatelessWidget {
  const ProgramTodayCard({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (!state.programActive) return const SizedBox.shrink();
    final p = programCopy(l, state.programId);
    final done = state.programDoneOn(dateOnly(DateTime.now()));
    final complete = state.programComplete;
    final step = p.steps[(state.programDayNumber - 1).clamp(0, 6)];
    return LumaPressable(
      pressedScale: 0.98,
      onPressed: () => openProgram(context, state, state.programId),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: lumaFrost(radius: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                AdvicePhoto(
                  state.programId == 'sleep' ? 'sleep' : 'pms',
                  width: 36,
                  height: 36,
                  radius: 10,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    p.name,
                    style: AppText.caption.copyWith(
                      color: settingsBodyColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  complete ? '7/7' : l.progDayOf(state.programDayNumber),
                  style: AppText.labelSmall.copyWith(color: AppColors.primary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _Dots(done: state.programDone.length),
            const SizedBox(height: 10),
            Text(
              complete ? l.progComplete : step.title,
              style: AppText.title.copyWith(color: settingsTitleColor),
            ),
            const SizedBox(height: 4),
            Text(
              complete
                  ? l.progCompleteBody
                  : done
                  ? l.progDoneToday
                  : step.body,
              style: AppText.bodySmall.copyWith(color: settingsBodyColor),
            ),
            if (!done && !complete) ...[
              const SizedBox(height: 12),
              LumaButton(
                label: l.progDoneButton,
                arrow: false,
                icon: PhosphorIconsRegular.check,
                onPressed: () => _markDone(context, state),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.done});

  final int done;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var i = 0; i < 7; i++) ...[
        if (i > 0) const SizedBox(width: 6),
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            height: 6,
            decoration: BoxDecoration(
              color: i < done ? AppColors.primary : settingsRoseSoft,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ],
    ],
  );
}

class ProgramScreen extends StatelessWidget {
  const ProgramScreen({super.key, required this.state, required this.id});

  final AppState state;
  final String id;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final l = context.l10n;
        final p = programCopy(l, id);
        final active = state.programId == id;
        final doneCount = active ? state.programDone.length : 0;
        final doneToday =
            active && state.programDoneOn(dateOnly(DateTime.now()));
        return SettingsPage(
          title: p.name,
          subtitle: p.description,
          children: [
            AdvicePhoto(
              id == 'sleep' ? 'sleep' : 'pms',
              width: double.infinity,
              height: 180,
              radius: 24,
            ),
            const SizedBox(height: 16),
            if (active) ...[_Dots(done: doneCount), const SizedBox(height: 16)],
            for (var i = 0; i < 7; i++)
              _StepRow(
                number: i + 1,
                step: p.steps[i],
                done: i < doneCount,
                current: active && i == doneCount,
              ),
            const SizedBox(height: 8),
            if (!active)
              LumaButton(
                label: l.progStart,
                arrow: false,
                onPressed: () async {
                  HapticFeedback.selectionClick();
                  await state.startProgram(id);
                },
              )
            else if (state.programComplete) ...[
              Text(
                l.progCompleteBody,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: settingsBodyColor),
              ),
              const SizedBox(height: 10),
              LumaButton(
                label: l.progAgain,
                arrow: false,
                onPressed: () => state.startProgram(id),
              ),
            ] else if (!doneToday)
              LumaButton(
                label: l.progDoneButton,
                arrow: false,
                icon: PhosphorIconsRegular.check,
                onPressed: () => _markDone(context, state),
              )
            else
              Text(
                l.progDoneToday,
                textAlign: TextAlign.center,
                style: AppText.label.copyWith(color: AppColors.primary),
              ),
            if (active)
              LumaButton.text(
                label: l.progStop,
                onPressed: () => state.stopProgram(),
              ),
          ],
        );
      },
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.number,
    required this.step,
    required this.done,
    required this.current,
  });

  final int number;
  final ProgramStep step;
  final bool done;
  final bool current;

  @override
  Widget build(BuildContext context) {
    final open = done || current;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: current
          ? BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: settingsRose, width: 1.5),
            )
          : lumaFrost(radius: 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? AppColors.primary : settingsRoseSoft,
            ),
            child: done
                ? const Icon(
                    PhosphorIconsBold.check,
                    size: 16,
                    color: Colors.white,
                  )
                : open
                ? Text(
                    '$number',
                    style: AppText.label.copyWith(color: AppColors.primary),
                  )
                : const Icon(
                    PhosphorIconsRegular.lockSimple,
                    size: 14,
                    color: settingsBodyColor,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: AppText.label.copyWith(
                    color: open ? settingsTitleColor : settingsBodyColor,
                  ),
                ),
                if (open) ...[
                  const SizedBox(height: 4),
                  Text(
                    step.body,
                    style: AppText.bodySmall.copyWith(color: settingsBodyColor),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
