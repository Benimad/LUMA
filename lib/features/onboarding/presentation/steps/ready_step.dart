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
          colors: [Color(0xFFF7B6CA), Color(0xFFC0577F), Color(0xFF7A2E52)],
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
    final engine = draft.previewEngine();
    final hasEstimates = engine.estimatesEnabled && engine.nextPeriod != null;
    final name = draft.name.trim();
    final fmt = DateFormat.MMMEd();

    final List<(String, String, String)> rows;
    if (draft.isPregnancy) {
      rows = [
        if (draft.dueDate != null)
          ('baby', 'Due date', DateFormat.yMMMMd().format(draft.dueDate!)),
      ];
    } else if (!hasEstimates) {
      rows = const [
        (
          'drop',
          "Let's learn your rhythm",
          'Log your period when it starts and your estimates begin.',
        ),
      ];
    } else {
      final ov = engine.nextOvulation!;
      rows = [
        (
          'drop',
          'Next period (estimate)',
          'Around ${fmt.format(engine.nextPeriod!)}',
        ),
        (
          'blossom',
          'Fertile window (estimate)',
          '${fmt.format(addDays(ov, -5))} – ${fmt.format(addDays(ov, 1))}',
        ),
      ];
    }

    return Column(
      children: [
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 150,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const PetalBurst(petal: LumaEmoji('blossom', size: 22)),
              AnimatedArt(
                motion: ArtMotion.pulse,
                rounds: 2,
                child: Container(
                  width: 128,
                  height: 128,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0xFFFFFFFF), Color(0xFFF8D3E0)],
                      stops: [0.1, 1],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x267A2E52),
                        blurRadius: 30,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: const Icon(
                    PhosphorIconsBold.check,
                    size: 58,
                    color: AppColors.wine,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        StaggerIn(
          child: Semantics(
            header: true,
            child: Text(
              "You're all set!",
              style: AppText.hero.copyWith(fontSize: 32),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        StaggerIn(
          index: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  name.isEmpty ? 'Welcome to LUMA' : 'Welcome to LUMA, $name',
                  style: AppText.lead.copyWith(fontSize: 17),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 6),
              const LumaEmoji('party', size: 24),
            ],
          ),
        ),
        StaggerIn(
          index: 1,
          child: Text(
            draft.isPregnancy
                ? "Let's take care of you and your baby."
                : "Let's take care of your health together.",
            style: AppText.lead.copyWith(fontSize: 17),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        for (var i = 0; i < rows.length; i++)
          StaggerIn(
            index: 2 + i,
            child: Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: 14,
              ),
              decoration: lumaFrost(),
              child: Row(
                children: [
                  LumaEmoji(rows[i].$1, size: 36),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rows[i].$2, style: AppText.bodySmall),
                        const SizedBox(height: 2),
                        Text(rows[i].$3, style: AppText.label),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (hasEstimates)
          Text(
            'Estimates only. Not a method of contraception.',
            style: AppText.caption,
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: AppSpacing.xl),
        const StaggerIn(index: 5, child: LumaFlowerBed()),
      ],
    );
  }
}
