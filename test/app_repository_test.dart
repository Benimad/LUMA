import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/domain/entities/app_data.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/repositories/app_repository.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:flutter_test/flutter_test.dart';

class MemoryAppRepository implements AppRepository {
  AppData data = const AppData();

  @override
  Future<AppData> load() async => data;

  @override
  Future<void> save(AppData value) async => data = value;

  @override
  Future<void> clear() async => data = const AppData();
}

void main() {
  test(
    'state uses the repository for saving, restoring and resetting',
    () async {
      final repository = MemoryAppRepository();
      final state = await AppState.load(repository);
      final today = dateOnly(DateTime.now());

      await state.completeOnboarding(
        lastPeriod: today,
        cycle: 28,
        period: 5,
        goal: 'Track my cycle',
      );
      await state.saveLog(today, DayLog(mood: 'calm', symptoms: {'Cramps'}));
      await state.setEnergy(today, 3);

      final restored = await AppState.load(repository);
      expect(restored.onboarded, isTrue);
      expect(restored.periodStarts, [today]);
      expect(restored.logFor(today)?.symptoms, {'Cramps'});
      expect(restored.energyFor(today), 3);

      await restored.resetAll();
      expect((await AppState.load(repository)).onboarded, isFalse);
      expect((await AppState.load(repository)).logs, isEmpty);
    },
  );
}
