// "My symptom patterns" on Today (DESIGN.md 25): Flo's pattern card in
// Petaly's look. One symptom at a time (swipe or ‹ ›): its art and name, a
// plain sentence about when it comes back, a dot grid (one row per cycle,
// period / fertile days tinted, logged days in wine) and "Ask Petaly".

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/widgets/luma_widgets.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/symptom_patterns.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/today/presentation/widgets/ask_bubble.dart';
import 'package:cycle_app/l10n/l10n.dart';

const _symptomArt = {
  'Cramps': 'cramps',
  'Headache': 'headache',
  'Bloating': 'bloating',
  'Fatigue': 'fatigue',
  'Acne': 'acne',
  'Back pain': 'backpain',
  'Nausea': 'nausea',
  'Cravings': 'cravings',
};

String patternSentence(AppLocalizations l, SymptomPattern p) {
  final total = p.rows.length;
  final n = p.cyclesWithMoment;
  return switch (p.moment) {
    CycleMoment.period => l.patPeriod(n, total),
    CycleMoment.afterPeriod => l.patAfter(n, total),
    CycleMoment.fertile => l.patFertile(n, total),
    CycleMoment.beforePeriod => l.patBefore(n, total),
    null => l.patNotYet(p.count),
  };
}

class SymptomPatternsCard extends StatefulWidget {
  const SymptomPatternsCard({
    super.key,
    required this.state,
    required this.today,
  });

  final AppState state;
  final DateTime today;

  @override
  State<SymptomPatternsCard> createState() => _SymptomPatternsCardState();
}

class _SymptomPatternsCardState extends State<SymptomPatternsCard> {
  int _page = 0;

  void _go(int delta, int total) {
    final next = (_page + delta).clamp(0, total - 1);
    if (next == _page) return;
    HapticFeedback.selectionClick();
    setState(() => _page = next);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.state;
    final patterns = symptomPatterns(
      engine: s.engine,
      logs: s.logs,
      today: widget.today,
    );
    if (patterns.isEmpty) return _empty(context, l);
    if (!s.isPremium) return _locked(context, l, patterns.first);
    final page = math.min(_page, patterns.length - 1);
    final p = patterns[page];
    final name = symptomLabel(l, p.symptom);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LumaCard(
      child: GestureDetector(
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v.abs() < 200) return;
          // Swipe towards the start = next (mirrored in RTL).
          _go((v < 0) != rtl ? 1 : -1, patterns.length);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.patTitle, style: AppText.titleSmall),
            const SizedBox(height: AppSpacing.md),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Column(
                key: ValueKey(p.symptom),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: settingsRoseSoft,
                        ),
                        child: _symptomArt[p.symptom] == null
                            ? const Icon(
                                PhosphorIconsRegular.bandaids,
                                size: 20,
                                color: AppColors.primary,
                              )
                            : LumaEmoji(_symptomArt[p.symptom]!, size: 24),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          name,
                          style: AppText.title.copyWith(
                            color: settingsTitleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    patternSentence(l, p),
                    style: AppText.body.copyWith(color: AppColors.plum),
                  ),
                  const SizedBox(height: 14),
                  for (final r in p.rows) _GridRow(row: r),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 14,
                    runSpacing: 4,
                    children: [
                      _Legend(
                        color: AppColors.phaseMenstruation,
                        label: l.patLegPeriod,
                      ),
                      _Legend(
                        color: AppColors.phaseFertile,
                        label: l.patLegFertile,
                      ),
                      _Legend(
                        color: AppColors.primary,
                        label: l.patLegLogged,
                        ring: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  LumaButton.secondary(
                    label: l.patAsk,
                    icon: PhosphorIconsRegular.sparkle,
                    onPressed: () => openAsk(context, s, l.patQuestion(name)),
                  ),
                ],
              ),
            ),
            if (patterns.length > 1) ...[
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    tooltip: l.tdStoryPrev,
                    onPressed: page > 0 ? () => _go(-1, patterns.length) : null,
                    icon: const Icon(PhosphorIconsRegular.caretLeft, size: 18),
                  ),
                  Text(
                    l.patPage(page + 1, patterns.length),
                    style: AppText.caption.copyWith(color: settingsBodyColor),
                  ),
                  IconButton(
                    tooltip: l.tdStoryNext,
                    onPressed: page < patterns.length - 1
                        ? () => _go(1, patterns.length)
                        : null,
                    icon: const Icon(PhosphorIconsRegular.caretRight, size: 18),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Free users see that a pattern exists (its grid, blurred) and the way
  /// to Premium; the symptom and the sentence stay hidden.
  Widget _locked(BuildContext context, AppLocalizations l, SymptomPattern p) =>
      LumaCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(l.patTitle, style: AppText.titleSmall)),
                const Icon(
                  PhosphorIconsFill.lockSimple,
                  size: 18,
                  color: AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ExcludeSemantics(
              child: IgnorePointer(
                child: ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Column(
                    children: [
                      for (final r in p.rows.take(4)) _GridRow(row: r),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l.pwPatternsLocked,
              style: AppText.body.copyWith(color: AppColors.plum),
            ),
            const SizedBox(height: 14),
            LumaButton(
              label: l.pwPatternsUnlock,
              icon: PhosphorIconsRegular.lockSimpleOpen,
              arrow: false,
              onPressed: () => openPremium(context, widget.state),
            ),
          ],
        ),
      );

  Widget _empty(BuildContext context, AppLocalizations l) => LumaCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.patTitle, style: AppText.titleSmall),
        const SizedBox(height: AppSpacing.md),
        Text(l.patEmptyTitle, style: AppText.label),
        const SizedBox(height: 8),
        for (final t in [l.patEmpty1, l.patEmpty2, l.patEmpty3])
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const Icon(
                  PhosphorIconsBold.check,
                  size: 16,
                  color: settingsRose,
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(t, style: AppText.body)),
              ],
            ),
          ),
        const SizedBox(height: 10),
        LumaButton.secondary(
          label: l.tdLogSymptoms,
          icon: PhosphorIconsRegular.plus,
          onPressed: () => showDaySheet(context, widget.state, widget.today),
        ),
      ],
    ),
  );
}

class _GridRow extends StatelessWidget {
  const _GridRow({required this.row});

  final PatternRow row;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat.MMMd().format(row.start),
                  style: AppText.labelSmall.copyWith(color: settingsTitleColor),
                ),
                Text(
                  row.current ? l.patCurrent : l.todayDayCount(row.length),
                  style: AppText.caption.copyWith(
                    color: settingsBodyColor,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 16,
              child: CustomPaint(
                painter: _DotsPainter(
                  row,
                  rtl: Directionality.of(context) == TextDirection.rtl,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DotsPainter extends CustomPainter {
  _DotsPainter(this.row, {required this.rtl});

  final PatternRow row;

  /// The cycle reads from the start side (right in Arabic).
  final bool rtl;

  /// Rows share a scale: a 35-day cycle fills the width.
  static const _scaleDays = 35;

  @override
  void paint(Canvas canvas, Size size) {
    final n = math.max(row.length, _scaleDays);
    final step = size.width / n;
    final r = math.min(step * 0.42, 5.0);
    for (var o = 0; o < row.length; o++) {
      final cx = step * (o + 0.5);
      final c = Offset(rtl ? size.width - cx : cx, size.height / 2);
      final color = switch (row.types[o]) {
        DayType.period => AppColors.phaseMenstruation,
        DayType.predictedPeriod => AppColors.blush,
        DayType.fertile => AppColors.phaseFertile,
        DayType.ovulation => AppColors.phaseOvulation,
        DayType.none => const Color(0xFFEDE4E8),
      };
      if (row.hits.contains(o)) {
        canvas.drawCircle(c, r + 2.5, Paint()..color = AppColors.primary);
        canvas.drawCircle(c, r - 0.5, Paint()..color = Colors.white);
        canvas.drawCircle(c, r - 2, Paint()..color = AppColors.primary);
      } else {
        canvas.drawCircle(c, r, Paint()..color = color);
      }
    }
  }

  @override
  bool shouldRepaint(_DotsPainter old) => old.row != row || old.rtl != rtl;
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label, this.ring = false});

  final Color color;
  final String label;
  final bool ring;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: ring ? Colors.white : color,
          border: ring ? Border.all(color: color, width: 3) : null,
        ),
      ),
      const SizedBox(width: 5),
      Text(label, style: AppText.caption.copyWith(color: settingsBodyColor)),
    ],
  );
}
