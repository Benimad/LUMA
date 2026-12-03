import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/core/theme/phase_copy.dart' show l10nOf;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/l10n/l10n.dart' show AppLocalizations;

const _title = Color(0xFF5A1F3D);
const _body = Color(0xFF654A5A);
const _rose = Color(0xFFE07A98);
const _roseSoft = Color(0xFFF9DCE5);
const _track = Color(0xFFF3D3DE);

String confidenceLabel(AppLocalizations l, Confidence c) => switch (c) {
  Confidence.learning => l.todayConfLearning,
  Confidence.low => l.todayConfLow,
  Confidence.medium => l.todayConfGood,
  Confidence.high => l.todayConfHigh,
};

/// "14 – 18 Dec" in the app language: the month once when both days share
/// it (the day number in the locale's month-day format becomes the range).
String periodRange(DateTime a, DateTime b) {
  final f = DateFormat.MMMd();
  if (a.year == b.year && a.month == b.month && a.day != b.day) {
    final day = DateFormat.d();
    final whole = f.format(b);
    final bDay = day.format(b);
    final i = whole.indexOf(bDay);
    if (i >= 0) {
      return whole.replaceRange(i, i + bDay.length, '${day.format(a)} – $bDay');
    }
  }
  if (a == b) return f.format(a);
  return '${f.format(a)} – ${f.format(b)}';
}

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

  String _why(AppLocalizations l) {
    final w = window;
    final n = w.cycles;
    if (w.confidence == Confidence.learning) {
      return l.todayWhyLearning(cycleSetting);
    }
    // Past "learning" there is at least one cycle, so both are set.
    final lo = w.shortest ?? cycleSetting;
    final hi = w.longest ?? cycleSetting;
    final span = lo == hi ? l.todayDayCount(lo) : l.todaySpanRange(lo, hi);
    if (w.varies) return l.todayWhyVaries(n, span);
    if (n < 3) {
      return '${l.todayWhyFewBased(n, span)} ${l.todayWhyFewMore(3 - n)}';
    }
    return l.todayWhySteady(n, span);
  }

  @override
  Widget build(BuildContext context) {
    final l = l10nOf(context);
    final likely = DateFormat.MMMEd().format(window.likely);
    return Semantics(
      container: true,
      label: l.todayNextSem(
        DateFormat.MMMMd().format(window.earliest),
        DateFormat.MMMMd().format(window.latest),
        likely,
        confidenceLabel(l, window.confidence),
      ),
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
                      l.todayNextPeriod,
                      style: AppText.titleSmall.copyWith(color: _title),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Room for "Gute Sicherheit"; a longer label ellipsizes
                  // instead of overflowing.
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 180),
                    child: ConfidencePill(confidence: window.confidence),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                periodRange(window.earliest, window.latest),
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
                l.todayMostLikely(likely),
                style: AppText.bodySmall.copyWith(color: _body),
              ),
              const SizedBox(height: 14),
              WindowTimeline(window: window, today: today),
              const SizedBox(height: 12),
              Text(_why(l), style: AppText.bodySmall.copyWith(color: _body)),
              if (energyMode) ...[
                const SizedBox(height: 6),
                Text(
                  l.todayEnergyModeNote,
                  style: AppText.caption.copyWith(color: _body),
                ),
              ],
              const SizedBox(height: 4),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: LumaPressable(
                  semanticLabel: l.todayHowLumaEstimates,
                  onPressed: () => showEstimateExplainer(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            l.todayHowEstimate,
                            style: AppText.label.copyWith(
                              color: _rose,
                              fontWeight: FontWeight.w700,
                            ),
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
      padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 11, 5),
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
              padding: const EdgeInsetsDirectional.only(end: 2),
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
          Flexible(
            child: Text(
              confidenceLabel(l10nOf(context), confidence),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.caption.copyWith(
                color: _title,
                fontWeight: FontWeight.w600,
              ),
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
            todayLabel: l10nOf(context).commonToday,
            textDirection: Directionality.of(context),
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
    required this.todayLabel,
    required this.textDirection,
  });

  final PeriodWindow window;
  final DateTime today;
  final double t;
  final TextStyle labelStyle;
  final String todayLabel;

  /// In right-to-left languages time runs from right to left.
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    final from = addDays(window.earliest, -3);
    final to = addDays(window.latest, 3);
    final days = diffDays(to, from);
    final step = size.width / days;
    double x(DateTime d) => diffDays(d, from) * step;
    const y = 12.0;
    final rtl = textDirection == TextDirection.rtl;
    // Shapes are drawn left to right, then mirrored for RTL; labels are
    // placed at the mirrored x so their text is not flipped.
    double mirror(double cx) => rtl ? size.width - cx : cx;
    canvas.save();
    if (rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }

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
    final onStrip = ti >= 0 && ti <= days;
    final tx = x(today) + step / 2;
    if (onStrip) {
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
    }
    canvas.restore();
    if (onStrip) {
      _label(canvas, todayLabel, mirror(tx), size);
    } else {
      _label(
        canvas,
        DateFormat.MMMd().format(window.likely),
        mirror(mid),
        size,
      );
    }
  }

  void _label(Canvas canvas, String text, double cx, Size size) {
    final tp = TextPainter(
      text: TextSpan(text: text, style: labelStyle),
      textDirection: textDirection,
    )..layout();
    final dx = (cx - tp.width / 2).clamp(0.0, size.width - tp.width);
    tp.paint(canvas, Offset(dx, 26));
  }

  @override
  bool shouldRepaint(_TimelinePainter old) =>
      old.t != t ||
      old.window != window ||
      old.today != today ||
      old.todayLabel != todayLabel ||
      old.textDirection != textDirection;
}

/// "How Petaly estimates", in plain words.
Future<void> showEstimateExplainer(BuildContext context) {
  final l = l10nOf(context);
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
                l.todayHowEstimate,
                textAlign: TextAlign.center,
                style: AppText.hero.copyWith(fontSize: 22),
              ),
            ),
            const SizedBox(height: 16),
            point(
              PhosphorIconsRegular.calendarBlank,
              l.todayExpOwnTitle,
              l.todayExpOwnBody,
            ),
            point(
              PhosphorIconsRegular.arrowsHorizontal,
              l.todayExpWindowTitle,
              l.todayExpWindowBody,
            ),
            point(
              PhosphorIconsRegular.chartBar,
              l.todayExpSureTitle,
              l.todayExpSureBody,
            ),
            point(
              PhosphorIconsRegular.arrowsClockwise,
              l.todayExpLearnTitle,
              l.todayExpLearnBody,
            ),
            const SizedBox(height: 4),
            Text(
              l.todayExpDisclaimer,
              style: AppText.caption.copyWith(color: _body),
            ),
            const SizedBox(height: 14),
            LumaButton(
              label: l.commonGotIt,
              arrow: false,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    ),
  );
}
