import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Where in the cycle a symptom was logged.
enum CycleMoment { period, afterPeriod, fertile, beforePeriod }

/// One cycle of the pattern grid: its days' types and the days (0-based
/// offsets from the start) when the symptom was logged.
class PatternRow {
  const PatternRow({
    required this.start,
    required this.types,
    required this.hits,
    required this.current,
  });

  final DateTime start;
  final List<DayType> types;
  final Set<int> hits;
  final bool current;

  int get length => types.length;
}

class SymptomPattern {
  const SymptomPattern({
    required this.symptom,
    required this.rows,
    required this.count,
    this.moment,
    this.cyclesWithMoment = 0,
  });

  final String symptom;

  /// Newest cycle first.
  final List<PatternRow> rows;

  /// Times logged in these cycles.
  final int count;

  /// The usual moment, once it came back in at least 2 cycles.
  final CycleMoment? moment;
  final int cyclesWithMoment;
}

CycleMoment momentOf(PatternRow row, int offset, int periodLength) {
  final t = row.types[offset];
  if (t == DayType.period || offset < periodLength) return CycleMoment.period;
  if (t == DayType.fertile || t == DayType.ovulation) {
    return CycleMoment.fertile;
  }
  // Fertile window not shown yet (first cycle): the luteal phase is about
  // the last 14 days.
  return row.length - offset <= 14
      ? CycleMoment.beforePeriod
      : CycleMoment.afterPeriod;
}

/// Patterns of the most logged symptoms over the last [maxCycles] cycles.
List<SymptomPattern> symptomPatterns({
  required CycleEngine engine,
  required Map<String, DayLog> logs,
  required DateTime today,
  int maxCycles = 3,
  int maxSymptoms = 3,
}) {
  final starts = engine.starts;
  if (starts.isEmpty || !engine.estimatesEnabled) return const [];
  today = dateOnly(today);
  final first = starts.length > maxCycles ? starts.length - maxCycles : 0;
  final cycles = <({DateTime start, int length, bool current})>[];
  for (var i = first; i < starts.length; i++) {
    final current = i == starts.length - 1;
    final length = current
        ? [
            diffDays(today, starts[i]) + 1,
            engine.avgCycle,
          ].reduce((a, b) => a > b ? a : b)
        : diffDays(starts[i + 1], starts[i]);
    if (length < 15 || length > 60) continue; // same rule as the engine
    cycles.add((start: starts[i], length: length, current: current));
  }
  if (cycles.isEmpty) return const [];

  final counts = <String, int>{};
  for (final c in cycles) {
    for (var o = 0; o < c.length; o++) {
      final day = addDays(c.start, o);
      if (day.isAfter(today)) break;
      for (final s in logs[dateKey(day)]?.symptoms ?? const <String>{}) {
        if (s != noSymptoms) counts[s] = (counts[s] ?? 0) + 1;
      }
    }
  }
  final top = counts.keys.toList()
    ..sort((a, b) => counts[b]!.compareTo(counts[a]!));

  return [
    for (final symptom in top.take(maxSymptoms))
      () {
        final rows = [
          for (final c in cycles.reversed)
            PatternRow(
              start: c.start,
              current: c.current,
              types: [
                for (var o = 0; o < c.length; o++)
                  engine.typeOf(addDays(c.start, o)),
              ],
              hits: {
                for (var o = 0; o < c.length; o++)
                  if (!addDays(c.start, o).isAfter(today) &&
                      (logs[dateKey(addDays(c.start, o))]?.symptoms.contains(
                            symptom,
                          ) ??
                          false))
                    o,
              },
            ),
        ];
        // For each moment, in how many cycles it was logged then.
        final perMoment = <CycleMoment, int>{};
        for (final r in rows) {
          final seen = {
            for (final o in r.hits) momentOf(r, o, engine.periodLength),
          };
          for (final m in seen) {
            perMoment[m] = (perMoment[m] ?? 0) + 1;
          }
        }
        CycleMoment? best;
        var bestCycles = 0;
        for (final m in CycleMoment.values) {
          final n = perMoment[m] ?? 0;
          if (n > bestCycles) {
            best = m;
            bestCycles = n;
          }
        }
        return SymptomPattern(
          symptom: symptom,
          rows: rows,
          count: counts[symptom]!,
          moment: bestCycles >= 2 ? best : null,
          cyclesWithMoment: bestCycles,
        );
      }(),
  ];
}
