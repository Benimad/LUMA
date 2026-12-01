import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/onboarding/presentation/onboarding_draft.dart';

/// Last step (DESIGN.md 11): a % ring "Building your cycle", then the
/// user's own petal ring, a summary, "Your first week" and one tip.
class ReadyStep extends StatefulWidget {
  const ReadyStep({super.key, required this.draft});

  final OnboardingDraft draft;

  static const building = Duration(milliseconds: 2200);

  @override
  State<ReadyStep> createState() => _ReadyStepState();
}

class _ReadyStepState extends State<ReadyStep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: ReadyStep.building,
  );
  bool _revealed = false;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      _revealed = true;
      return;
    }
    _c.forward().then((_) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      setState(() => _revealed = true);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      switchInCurve: Curves.easeOutCubic,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: Tween(begin: 0.96, end: 1.0).animate(a),
          child: child,
        ),
      ),
      child: _revealed
          ? _Summary(key: const ValueKey('summary'), draft: widget.draft)
          : _Building(key: const ValueKey('building'), progress: _c),
    );
  }
}

class _Building extends StatelessWidget {
  const _Building({super.key, required this.progress});

  final Animation<double> progress;

  static const _lines = [
    'Reading your answers',
    'Estimating your next period',
    'Drawing your cycle',
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final p = Curves.easeInOutCubic.transform(progress.value);
        final done = (p * _lines.length).floor();
        return Column(
          children: [
            const SizedBox(height: AppSpacing.xxl),
            SizedBox.square(
              dimension: 200,
              child: CustomPaint(
                painter: _PercentRing(p),
                child: Center(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${(p * 100).round()}',
                          style: AppText.bigNumber.copyWith(fontSize: 52),
                        ),
                        TextSpan(text: ' %', style: AppText.titleSmall),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Semantics(
              header: true,
              liveRegion: true,
              child: Text(
                'Building your cycle',
                style: AppText.hero,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            for (var i = 0; i < _lines.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: i < done ? 1 : 0.25,
                      child: const Icon(
                        PhosphorIconsFill.checkCircle,
                        size: 20,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    SizedBox(
                      width: 230,
                      child: Text(
                        _lines[i],
                        style: i < done
                            ? AppText.label
                            : AppText.label.copyWith(
                                color: AppColors.plumMuted,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PercentRing extends CustomPainter {
  _PercentRing(this.p);

  final double p;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 8;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..color = AppColors.hairline,
    );
    if (p <= 0) return;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * p,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          colors: [Color(0xFFD9C6E3), Color(0xFFC25670), Color(0xFFB4485F)],
          transform: GradientRotation(-math.pi / 2),
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_PercentRing old) => old.p != p;
}

class _Summary extends StatelessWidget {
  const _Summary({super.key, required this.draft});

  final OnboardingDraft draft;

  @override
  Widget build(BuildContext context) {
    final today = dateOnly(DateTime.now());
    final engine = draft.previewEngine();
    final petals = engine.estimatesEnabled
        ? RingPetal.fromEngine(engine, today)
        : const <RingPetal>[];
    final day = engine.cycleDay(today);
    final todayIndex = day != null && day <= petals.length ? day - 1 : null;
    final name = draft.name.trim();
    final fmt = DateFormat.MMMEd();

    final String title;
    final List<(IconData, String, String)> rows;
    if (draft.isPregnancy) {
      title = name.isEmpty
          ? 'Your journal is ready'
          : 'Your journal is ready, $name';
      rows = [
        if (draft.dueDate != null)
          (
            PhosphorIconsDuotone.baby,
            'Due date',
            DateFormat.yMMMMd().format(draft.dueDate!),
          ),
      ];
    } else if (petals.isEmpty) {
      title = name.isEmpty
          ? "Let's learn your rhythm"
          : "Let's learn your rhythm, $name";
      rows = const [];
    } else {
      title = name.isEmpty
          ? 'Your cycle is ready'
          : 'Your cycle is ready, $name';
      final next = engine.nextPeriod!;
      final ov = engine.nextOvulation!;
      rows = [
        (
          PhosphorIconsDuotone.drop,
          'Next period (estimate)',
          'Around ${fmt.format(next)}',
        ),
        (
          PhosphorIconsDuotone.flowerLotus,
          'Fertile window (estimate)',
          '${fmt.format(addDays(ov, -5))} – ${fmt.format(addDays(ov, 1))}',
        ),
      ];
    }

    final firstRow = petals.isEmpty && !draft.isPregnancy
        ? (
            'TODAY',
            PhosphorIconsRegular.drop,
            'Log your period when it starts',
            'YOUR ESTIMATES BEGIN THEN',
            true,
          )
        : (
            'TODAY',
            PhosphorIconsRegular.pencilSimple,
            'Log how you feel',
            'TAKES UNDER A MINUTE',
            true,
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: petals.isNotEmpty
              ? PetalRing(
                  petals: petals,
                  todayIndex: todayIndex,
                  size: 232,
                  center: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Day', style: AppText.bodySmall),
                      Text(
                        '${day ?? '–'}',
                        style: AppText.bigNumber.copyWith(fontSize: 48),
                      ),
                      if (engine.phase(today) case final p?)
                        Text(
                          phaseName(p).split(' (').first,
                          style: AppText.labelSmall,
                          textAlign: TextAlign.center,
                        ),
                    ],
                  ),
                )
              : const LumaMark(size: 112),
        ),
        const SizedBox(height: AppSpacing.xl),
        StaggerIn(
          index: 2,
          child: Semantics(
            header: true,
            child: Text(title, style: AppText.hero),
          ),
        ),
        if (rows.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          StaggerIn(
            index: 3,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < rows.length; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.md),
                    Expanded(child: _Stat(row: rows[i])),
                  ],
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        StaggerIn(
          index: 4,
          child: LumaPlanCard(
            title: 'Your first week',
            badge: 'WEEK 1',
            rows: [
              firstRow,
              (
                'DAY 2',
                PhosphorIconsRegular.sparkle,
                'Ask why you feel that way',
                'LUMA EXPLAINS YOUR PHASE',
                false,
              ),
              (
                'DAY 4',
                PhosphorIconsRegular.flowerLotus,
                'Watch your ring fill in',
                'ONE PETAL PER DAY',
                false,
              ),
              (
                'DAY 7',
                PhosphorIconsRegular.chartLineUp,
                'Spot your first patterns',
                'CLEARER AFTER 2–3 CYCLES',
                false,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const StaggerIn(
          index: 5,
          child: LumaTipCard(
            lead: 'Once a day is enough.',
            text:
                'A short log each day helps your estimates get sharper '
                'over the next few cycles.',
          ),
        ),
        if (petals.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            'Estimates only. Not a method of contraception.',
            style: AppText.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.row});

  final (IconData, String, String) row;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: const ShapeDecoration(
        color: AppColors.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          side: BorderSide(color: AppColors.hairline),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumaIconBadge(
            icon: row.$1,
            tint: AppColors.primarySoft,
            size: 36,
            square: true,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(row.$2, style: AppText.caption),
          const SizedBox(height: 2),
          Text(row.$3, style: AppText.label),
        ],
      ),
    );
  }
}
