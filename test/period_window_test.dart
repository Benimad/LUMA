import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:flutter_test/flutter_test.dart';

CycleEngine _engine(List<int> lengths, {int setting = 28}) {
  var d = DateTime(2026, 1, 1);
  final starts = [d];
  for (final l in lengths) {
    d = addDays(d, l);
    starts.add(d);
  }
  return CycleEngine(starts: starts, cycleLength: setting, periodLength: 5);
}

void main() {
  test('no data: no window', () {
    final e = CycleEngine(starts: const [], cycleLength: 28, periodLength: 5);
    expect(e.nextWindow, isNull);
  });

  test('one start: learning, setting ± 3 days', () {
    final w = _engine(const [], setting: 30).nextWindow!;
    expect(w.confidence, Confidence.learning);
    expect(w.likely, DateTime(2026, 1, 31));
    expect(w.earliest, DateTime(2026, 1, 28));
    expect(w.latest, DateTime(2026, 2, 3));
    expect(w.cycles, 0);
  });

  test('two cycles: low confidence, at least ± 3', () {
    final w = _engine(const [28, 29]).nextWindow!;
    expect(w.confidence, Confidence.low);
    expect(diffDays(w.latest, w.likely), 3);
  });

  test('steady cycles: high confidence, narrow window', () {
    final w = _engine(const [28, 28, 29, 28, 27]).nextWindow!;
    expect(w.confidence, Confidence.high);
    expect(diffDays(w.latest, w.earliest), 2); // ± 1
    expect(w.varies, isFalse);
  });

  test('cycles 3–4 days apart: medium', () {
    final w = _engine(const [26, 32, 28, 33, 25]).nextWindow!;
    expect(w.confidence, Confidence.medium);
  });

  test('very irregular (PCOS-like): low, wide window capped at ± 7', () {
    final w = _engine(const [24, 45, 31, 52, 28]).nextWindow!;
    expect(w.confidence, Confidence.low);
    expect(w.varies, isTrue);
    expect(diffDays(w.latest, w.likely), 7);
    expect(w.shortest, 24);
    expect(w.longest, 52);
  });

  test('uses only the last 6 cycles', () {
    final w = _engine(const [40, 40, 40, 28, 28, 28, 28, 28, 28]).nextWindow!;
    expect(w.confidence, Confidence.high);
    expect(w.cycles, 6);
  });

  test('works with single-date estimates off (energy mode)', () {
    var d = DateTime(2026, 1, 1);
    final e = CycleEngine(
      starts: [d, addDays(d, 30)],
      cycleLength: 28,
      periodLength: 5,
      estimatesEnabled: false,
    );
    expect(e.nextPeriod, isNull);
    expect(e.nextWindow, isNotNull);
  });
}
