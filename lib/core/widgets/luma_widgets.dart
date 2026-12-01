// Small shared components from design/DESIGN.md section 5.

import 'package:flutter/material.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/core/theme/app_theme.dart';

/// White card with continuous corners (24), hairline and a very soft shadow
/// (DESIGN.md 11). [highlighted] = primarySoft fill, berry hairline
/// (today's insight only). Stays a Material so InkWell rows inside work.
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
    return DecoratedBox(
      decoration: const ShapeDecoration(
        shape: RoundedSuperellipseBorder(borderRadius: AppRadii.cardBorder),
        shadows: [
          BoxShadow(
            color: Color(0x0D2E2530),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: highlighted ? AppColors.primarySoft : AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadii.cardBorder,
          side: BorderSide(
            color: highlighted ? const Color(0x33B4485F) : AppColors.hairline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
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
