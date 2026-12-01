import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);
const _rose = Color(0xFFE07A98);
const _roseSoft = Color(0xFFF9DCE5);
const _track = Color(0xFFF3D3DE);

String confidenceLabel(Confidence c) => switch (c) {
  Confidence.learning => 'Learning',
  Confidence.low => 'Low confidence',
  Confidence.medium => 'Good confidence',
  Confidence.high => 'High confidence',
};

/// "Next period · 14 – 18 Dec": the estimate as a window with how sure it is
/// (DESIGN.md 18, design/FLO_PAIN_POINTS.md #6).
class NextPeriodCard extends StatelessWidget {
  const NextPeriodCard({
    super.key,
    required this.window,
    required this.today,
    required this.cycleSetting,
    this.energyMode = false,
  });

  final PeriodWindow window;
  final DateTime today;
  final int cycleSetting;
  final bool energyMode;

  String get _range {
    final a = window.earliest;
    final b = window.latest;
    if (a.month == b.month) {
      return '${a.day} – ${DateFormat('d MMM').format(b)}';
    }
    return '${DateFormat('d MMM').format(a)} – ${DateFormat('d MMM').format(b)}';
  }

  String get _why {
    final w = window;
    final n = w.cycles;
    if (w.confidence == Confidence.learning) {
      return 'Based on your cycle length setting ($cycleSetting days). '
          'Log your next period and LUMA starts learning your rhythm.';
    }
    final span = w.shortest == w.longest
        ? '${w.shortest} days'
        : '${w.shortest}–${w.longest} days';
    if (w.varies) {
      return 'Your last $n cycles were $span, so the window is wider. '
          'That is common, and it gets sharper as you log.';
    }
    if (n < 3) {
      final more = 3 - n;
      return 'Based on $n logged ${n == 1 ? 'cycle' : 'cycles'} ($span). '
          'Log $more more to sharpen it.';
    }
    return 'Based on your last $n cycles ($span).';
  }

  @override
  Widget build(BuildContext context) {
    final likely = DateFormat('EEE d MMM').format(window.likely);
    return Semantics(
      container: true,
      label:
          'Next period likely between '
          '${DateFormat('d MMMM').format(window.earliest)} and '
          '${DateFormat('d MMMM').format(window.latest)}, most likely $likely. '
          '${confidenceLabel(window.confidence)}.',
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
        decoration: lumaFrost(radius: 24),
        child: ExcludeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: _roseSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      PhosphorIconsFill.drop,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Next period',
                      style: AppText.titleSmall.copyWith(color: _title),
                    ),
                  ),
                  ConfidencePill(confidence: window.confidence),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                _range,
                style: const TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 28,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.6,
                  color: _title,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Most likely $likely',
                style: AppText.bodySmall.copyWith(color: _body),
              ),
              const SizedBox(height: 14),
              WindowTimeline(window: window, today: today),
              const SizedBox(height: 12),
              Text(_why, style: AppText.bodySmall.copyWith(color: _body)),
              if (energyMode) ...[
                const SizedBox(height: 6),
                Text(
                  'Energy mode is on, so Today shows no single date.',
                  style: AppText.caption.copyWith(color: _body),
                ),
              ],
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: LumaPressable(
                  semanticLabel: 'How LUMA estimates',
                  onPressed: () => showEstimateExplainer(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'How we estimate',
                          style: AppText.label.copyWith(
                            color: _rose,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          PhosphorIconsBold.caretRight,
                          size: 13,
                          color: _rose,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Four signal bars and a word: confidence never relies on colour alone.
class ConfidencePill extends StatelessWidget {
  const ConfidencePill({super.key, required this.confidence});

  final Confidence confidence;

  int get _level => switch (confidence) {
    Confidence.learning => 1,
    Confidence.low => 2,
    Confidence.medium => 3,
    Confidence.high => 4,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(9, 5, 11, 5),
      decoration: BoxDecoration(
        color: _roseSoft,
        borderRadius: AppRadii.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < 4; i++)
            Padding(
              padding: const EdgeInsets.only(right: 2),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: i < _level ? 1 : 0),
                duration: Duration(milliseconds: 260 + 90 * i),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => Container(
                  width: 3.5,
                  height: 5.0 + 3 * i,
                  decoration: BoxDecoration(
                    color: Color.lerp(_track, AppColors.primary, v),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          const SizedBox(width: 5),
          Text(
            confidenceLabel(confidence),
            style: AppText.caption.copyWith(
              color: _title,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Days around the window: the window grows from the likely day, with the
/// likely day and today marked.
class WindowTimeline extends StatelessWidget {
  const WindowTimeline({super.key, required this.window, required this.today});

  final PeriodWindow window;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.disableAnimationsOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduce ? 1 : 0, end: 1),
      duration: reduce ? Duration.zero : const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) => SizedBox(
        height: 40,
        width: double.infinity,
        child: CustomPaint(
          painter: _TimelinePainter(
            window: window,
            today: dateOnly(today),
            t: t,
            labelStyle: AppText.caption.copyWith(color: _body, fontSize: 11),
          ),
        ),
      ),
    );
  }
}

class _TimelinePainter extends CustomPainter {
  _TimelinePainter({
    required this.window,
    required this.today,
    required this.t,
    required this.labelStyle,
  });

  final PeriodWindow window;
  final DateTime today;
  final double t;
  final TextStyle labelStyle;

  @override
  void paint(Canvas canvas, Size size) {
    final from = addDays(window.earliest, -3);
    final to = addDays(window.latest, 3);
    final days = diffDays(to, from);
    final step = size.width / days;
    double x(DateTime d) => diffDays(d, from) * step;
    const y = 12.0;

    // Track and day ticks.
    final track = Paint()..color = _track;
    canvas.drawRRect(
      RRect.fromLTRBR(0, y - 3, size.width, y + 3, const Radius.circular(3)),
      track,
    );

    // The window, growing out from the likely day.
    final mid = x(window.likely) + step / 2;
    final left = mid - (mid - x(window.earliest)) * t;
    final right = mid + (x(window.latest) + step - mid) * t;
    final range = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF2A7BD), _rose, Color(0xFFF2A7BD)],
      ).createShader(Rect.fromLTRB(left, y - 5, right, y + 5));
    canvas.drawRRect(
      RRect.fromLTRBR(left, y - 5, right, y + 5, const Radius.circular(5)),
      range,
    );

    // Likely day: white dot with a wine ring.
    canvas.drawCircle(Offset(mid, y), 7, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset(mid, y),
      7,
      Paint()
        ..color = AppColors.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // Today, if it falls on the strip.
    final ti = diffDays(today, from);
    if (ti >= 0 && ti <= days) {
      final tx = x(today) + step / 2;
      canvas.drawRRect(
        RRect.fromLTRBR(
          tx - 1.5,
          y - 10,
          tx + 1.5,
          y + 10,
          const Radius.circular(2),
        ),
        Paint()..color = _title,
      );
      _label(canvas, 'Today', tx, size);
    } else {
      _label(canvas, DateFormat('d MMM').format(window.likely), mid, size);
    }
  }

  void _label(Canvas canvas, String text, double cx, Size size) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    final dx = (cx - tp.width / 2).clamp(0.0, size.width - tp.width);
    tp.paint(canvas, Offset(dx, 26));
  }

  @override
  bool shouldRepaint(_TimelinePainter old) =>
      old.t != t || old.window != window || old.today != today;
}

/// "How LUMA estimates", in plain words.
Future<void> showEstimateExplainer(BuildContext context) {
  Widget point(IconData icon, String title, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: _roseSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 17, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppText.label.copyWith(color: _title)),
              const SizedBox(height: 2),
              Text(text, style: AppText.bodySmall.copyWith(color: _body)),
            ],
          ),
        ),
      ],
    ),
  );
  return g.showGlassSheet<void>(
    context: context,
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'How we estimate',
                style: AppText.hero.copyWith(fontSize: 22),
              ),
            ),
            const SizedBox(height: 16),
            point(
              PhosphorIconsRegular.calendarBlank,
              'From your own periods',
              'We average your last 6 cycles. Before that, we use the cycle '
                  'length you chose.',
            ),
            point(
              PhosphorIconsRegular.arrowsHorizontal,
              'A window, not one day',
              'Cycles move by a few days, so we show the days your period is '
                  'likely to start. The more your cycles vary, the wider it is.',
            ),
            point(
              PhosphorIconsRegular.chartBar,
              'How sure we are',
              'Learning: no full cycle yet. Low: 1–2 cycles or cycles that '
                  'vary a lot. Good and High: 3 or more steady cycles.',
            ),
            point(
              PhosphorIconsRegular.arrowsClockwise,
              'It learns as you log',
              'Each period you log updates the window right away.',
            ),
            const SizedBox(height: 4),
            Text(
              'Estimates only, not medical advice or a method of '
              'contraception.',
              style: AppText.caption.copyWith(color: _body),
            ),
            const SizedBox(height: 14),
            LumaButton(
              label: 'Got it',
              arrow: false,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    ),
  );
}
