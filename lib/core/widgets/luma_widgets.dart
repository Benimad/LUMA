// Small shared components from design/DESIGN.md section 5.

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../cycle_engine.dart';
import '../theme/app_theme.dart';

/// White card, radius 24, hairline border, padding 20, no shadow.
/// [highlighted] = peach fill, no border (today's insight only).
class LumaCard extends StatelessWidget {
  const LumaCard({
    super.key,
    required this.child,
    this.highlighted = false,
    this.padding = const EdgeInsets.all(AppSpacing.card),
  });

  final Widget child;
  final bool highlighted;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: highlighted ? AppColors.peach : null,
      shape: highlighted
          ? const RoundedRectangleBorder(borderRadius: AppRadii.cardAll)
          : null,
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Pill with the phase fill and its on-fill text color.
class PhaseBadge extends StatelessWidget {
  const PhaseBadge({super.key, required this.phase});

  final Phase phase;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: phaseFill(phase),
        borderRadius: AppRadii.pillAll,
      ),
      child: Text(
        phaseName(phase),
        style: AppText.caption.copyWith(color: phaseOnFill(phase)),
      ),
    );
  }
}

/// Small "Estimate" tag next to predictions.
class EstimateBadge extends StatelessWidget {
  const EstimateBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadii.tag)),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Text('Estimate', style: AppText.caption),
    );
  }
}

/// Asks for the day a period started (today or up to 120 days back),
/// saves it and confirms with a snackbar.
Future<void> pickPeriodStart(BuildContext context, AppState state) async {
  final today = dateOnly(DateTime.now());
  final picked = await showDatePicker(
    context: context,
    initialDate: today,
    firstDate: addDays(today, -120),
    lastDate: today,
    helpText: 'When did your period start?',
    confirmText: 'Save',
  );
  if (picked == null || !context.mounted) return;
  await savePeriodStart(context, state, picked);
}

/// Saves a period start and shows what happened.
Future<void> savePeriodStart(
  BuildContext context,
  AppState state,
  DateTime day,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final today = dateOnly(DateTime.now());
  final when = diffDays(day, today) == 0
      ? 'today'
      : MaterialLocalizations.of(context).formatMediumDate(day);
  try {
    await state.addPeriodStart(day);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Period start saved for $when.')));
  } catch (_) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text("Couldn't save. Try again.")),
      );
  }
}
