import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// What the "trying to conceive" card says today.
enum TtcMoment {
  /// A positive (or faint) pregnancy test was logged this cycle.
  positive,

  /// Inside the estimated fertile window.
  fertile,

  /// After ovulation: waiting for the day a pregnancy test is reliable.
  waitForTest,

  /// The period is due (or late): a test is reliable now.
  testNow,

  /// Before the fertile window.
  beforeWindow,

  /// No cycle data yet.
  unknown,
}

class TtcStatus {
  const TtcStatus({
    required this.moment,
    required this.days,
    required this.ovulationTests,
    this.lastPositiveLh,
  });

  final TtcMoment moment;

  /// Days until the fertile window (beforeWindow) or until a pregnancy
  /// test is reliable (waitForTest).
  final int days;

  /// Ovulation tests logged since the cycle started.
  final int ovulationTests;
  final DateTime? lastPositiveLh;
}

TtcStatus ttcStatus({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required DateTime today,
}) {
  today = dateOnly(today);
  final start = engine.lastStart;
  var tests = 0;
  DateTime? lh;
  var positive = false;
  if (start != null) {
    for (var d = start; !d.isAfter(today); d = addDays(d, 1)) {
      final log = logs[dateKey(d)];
      if (log == null) continue;
      if (log.ovulationTest != null) tests++;
      if (log.ovulationTest == 'Positive') lh = d;
      if (log.pregnancyTest == 'Positive' ||
          log.pregnancyTest == 'Faint line') {
        positive = true;
      }
    }
  }
  TtcStatus status(TtcMoment m, [int days = 0]) => TtcStatus(
    moment: m,
    days: days,
    ovulationTests: tests,
    lastPositiveLh: lh,
  );

  if (positive) return status(TtcMoment.positive);
  final next = engine.nextPeriod;
  final phase = engine.phase(today);
  if (next == null || phase == null) return status(TtcMoment.unknown);
  final toPeriod = diffDays(next, today);
  final ovulation = engine.nextOvulation;
  if (phase == Phase.fertile || phase == Phase.ovulation) {
    return status(TtcMoment.fertile);
  }
  if (phase == Phase.luteal || toPeriod <= 0) {
    return toPeriod > 0
        ? status(TtcMoment.waitForTest, toPeriod)
        : status(TtcMoment.testNow);
  }
  // Period or follicular phase: the window opens 5 days before ovulation.
  final windowIn = ovulation == null ? 0 : diffDays(ovulation, today) - 5;
  return windowIn > 0
      ? status(TtcMoment.beforeWindow, windowIn)
      : status(TtcMoment.fertile);
}

/// Reads an ovulation strip from how dark the test line is next to the
/// control line (0 = no line, 1 = as dark as the control line or darker).
String ovulationResultFor(double darkness) => darkness >= 0.85
    ? 'Positive'
    : darkness >= 0.4
    ? 'Unclear'
    : 'Negative';
