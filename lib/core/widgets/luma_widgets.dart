// Small shared components from design/DESIGN.md section 5.

import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/core/design_system/core_l10n.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/l10n/l10n.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// White card with continuous corners (24) and one soft wide shadow, no
/// hairline (DESIGN.md 47). [highlighted] = primarySoft fill, berry hairline
/// (today's insight only). Stays a Material so InkWell rows inside work.
class LumaCard extends StatelessWidget {
  const LumaCard({
    super.key,
    required this.child,
    this.highlighted = false,
    this.padding = const EdgeInsets.all(AppSpacing.card),
    this.sprig,
    this.sprigWidth = 120,
  });

  final Widget child;
  final bool highlighted;
  final EdgeInsetsGeometry padding;

  /// A flower decoration (LumaDecor name) tucked in the top-right corner,
  /// behind the content (DESIGN.md 49).
  final String? sprig;
  final double sprigWidth;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: const RoundedSuperellipseBorder(
          borderRadius: AppRadii.cardBorder,
        ),
        // DESIGN.md 49: frosted card, white rim, soft pink glow.
        shadows: AppShadows.card,
      ),
      child: Material(
        color: highlighted ? AppColors.primarySoft : AppShadows.frostFill,
        shape: RoundedSuperellipseBorder(
          borderRadius: AppRadii.cardBorder,
          side: BorderSide(
            color: highlighted ? const Color(0x33B4485F) : AppShadows.frostRim,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: sprig == null
            ? Padding(padding: padding, child: child)
            : Stack(
                children: [
                  PositionedDirectional(
                    top: -4,
                    end: -4,
                    child: FlowerDecor(sprig!, width: sprigWidth, opacity: 0.9),
                  ),
                  Padding(padding: padding, child: child),
                ],
              ),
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
        phaseText(coreL10n(context), phase),
        style: AppText.caption.copyWith(color: phaseOnFill(phase)),
      ),
    );
  }
}

/// Short phase name for badges, in the app language.
String phaseText(AppLocalizations l, Phase p) => switch (p) {
  Phase.menstruation => l.corePhasePeriod,
  Phase.follicular => l.corePhaseFollicular,
  Phase.fertile => l.corePhaseFertile,
  Phase.ovulation => l.corePhaseOvulation,
  Phase.luteal => l.corePhaseLuteal,
};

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
      child: Text(coreL10n(context).coreEstimate, style: AppText.caption),
    );
  }
}

/// Asks for the day a period started (today or up to 120 days back),
/// saves it and confirms with a snackbar.
Future<void> pickPeriodStart(BuildContext context, AppState state) async {
  final today = dateOnly(DateTime.now());
  DateTime? picked = today;
  final confirmed = await g.showGlassSheet<bool>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setSheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                coreL10n(context).corePeriodStartQuestion,
                textAlign: TextAlign.center,
                style: AppText.hero.copyWith(fontSize: 22),
              ),
              const SizedBox(height: AppSpacing.lg),
              LumaMonthCalendar(
                firstDate: addDays(today, -120),
                lastDate: today,
                selected: picked,
                rangeLength: state.periodLength,
                onSelected: (d) => setSheet(() => picked = d),
              ),
              const SizedBox(height: AppSpacing.lg),
              LumaButton(
                label: coreL10n(context).commonSave,
                onPressed: picked == null
                    ? null
                    : () => Navigator.of(context).pop(true),
              ),
            ],
          ),
        ),
      ),
    ),
  );
  if (confirmed != true || picked == null || !context.mounted) return;
  await savePeriodStart(context, state, picked!);
}

/// Saves a period start and shows what happened.
Future<void> savePeriodStart(
  BuildContext context,
  AppState state,
  DateTime day,
) async {
  final toaster = LumaToaster.of(context);
  final l = coreL10n(context);
  final today = dateOnly(DateTime.now());
  final savedText = diffDays(day, today) == 0
      ? l.coreSavedToday
      : l.coreSavedOn(MaterialLocalizations.of(context).formatMediumDate(day));
  // Compare with the estimate before it changes (the common "Predictions
  // updated", in plain words).
  final before = state.engine;
  final estimate = before.nextWindow?.likely;
  final isNewest = before.lastStart == null || day.isAfter(before.lastStart!);
  try {
    await state.addPeriodStart(day);
    var text = savedText;
    if (estimate != null && isNewest && !state.energyMode) {
      final off = diffDays(day, estimate);
      text = off == 0
          ? l.coreSavedOnTime
          : off < 0
          ? l.coreSavedEarlier(off.abs())
          : l.coreSavedLater(off);
    }
    toaster.show(text);
  } catch (_) {
    toaster.show(l.coreSaveFailed, kind: ToastKind.error);
  }
}
