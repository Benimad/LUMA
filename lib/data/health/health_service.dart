import 'package:flutter/foundation.dart';
import 'package:health/health.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Last night's sleep and today's steps.
class HealthToday {
  const HealthToday({this.sleepMinutes, this.steps});

  final int? sleepMinutes;
  final int? steps;

  bool get isEmpty => (sleepMinutes ?? 0) == 0 && (steps ?? 0) == 0;
}

/// Apple Health / Health Connect, read only (DESIGN.md 38).
abstract class HealthService {
  /// iOS or Android (the plugin exists here).
  bool get supported;

  /// Health Connect installed (Android); always true on iOS.
  Future<bool> available();

  /// Asks to read sleep, steps and weight. True when allowed.
  Future<bool> requestAccess();

  Future<HealthToday> today(DateTime now);

  /// The last weight of each day in [from]..[to], in kg, by date key.
  Future<Map<String, double>> weights(DateTime from, DateTime to);

  static HealthService instance = const NoHealthService();
}

class NoHealthService implements HealthService {
  const NoHealthService();

  @override
  bool get supported => false;
  @override
  Future<bool> available() async => false;
  @override
  Future<bool> requestAccess() async => false;
  @override
  Future<HealthToday> today(DateTime now) async => const HealthToday();
  @override
  Future<Map<String, double>> weights(DateTime from, DateTime to) async =>
      const {};
}

class PluginHealthService implements HealthService {
  PluginHealthService();

  final _health = Health();
  bool _configured = false;

  bool get _ios => defaultTargetPlatform == TargetPlatform.iOS;

  HealthDataType get _sleep =>
      _ios ? HealthDataType.SLEEP_ASLEEP : HealthDataType.SLEEP_SESSION;

  List<HealthDataType> get _types => [
    HealthDataType.STEPS,
    _sleep,
    HealthDataType.WEIGHT,
  ];

  Future<void> _configure() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  @override
  bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android);

  @override
  Future<bool> available() async {
    if (!supported) return false;
    if (_ios) return true;
    await _configure();
    return _health.isHealthConnectAvailable();
  }

  @override
  Future<bool> requestAccess() async {
    if (!await available()) return false;
    return _health.requestAuthorization(
      _types,
      permissions: [for (final _ in _types) HealthDataAccess.READ],
    );
  }

  @override
  Future<HealthToday> today(DateTime now) async {
    await _configure();
    final midnight = dateOnly(now);
    int? steps;
    int? sleep;
    try {
      steps = await _health.getTotalStepsInInterval(midnight, now);
    } catch (_) {}
    try {
      // Last night: from 6 pm yesterday until now.
      final points = await _health.getHealthDataFromTypes(
        types: [_sleep],
        startTime: midnight.subtract(const Duration(hours: 6)),
        endTime: now,
      );
      final minutes = points.fold<int>(
        0,
        (sum, p) => sum + p.dateTo.difference(p.dateFrom).inMinutes,
      );
      sleep = minutes == 0 ? null : minutes;
    } catch (_) {}
    return HealthToday(sleepMinutes: sleep, steps: steps);
  }

  @override
  Future<Map<String, double>> weights(DateTime from, DateTime to) async {
    await _configure();
    final out = <String, double>{};
    try {
      final points = await _health.getHealthDataFromTypes(
        types: const [HealthDataType.WEIGHT],
        startTime: from,
        endTime: to,
      );
      points.sort((a, b) => a.dateFrom.compareTo(b.dateFrom));
      for (final p in points) {
        final v = p.value;
        if (v is NumericHealthValue) {
          out[dateKey(p.dateFrom)] = v.numericValue.toDouble();
        }
      }
    } catch (_) {}
    return out;
  }
}
