import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Goal values stored in AppState. Other screens compare against these
/// strings, so they must not change.
abstract final class Goals {
  static const track = 'Track my cycle';
  static const body = 'Understand my energy';
  static const trying = 'Trying to conceive';
  static const pregnancy = 'Follow my pregnancy';
}

/// Health goals (screen 4, several allowed). Reference: design/
/// reference_onboarding_v5.png.
abstract final class HealthGoals {
  static const track = 'Track my cycle';
  static const symptoms = 'Understand my symptoms';
  static const learn = 'Learn about my health';
  static const pregnancy = 'Pregnancy planning';
  static const all = [track, symptoms, learn, pregnancy];
}

/// Focus (screen 6, one choice): decides the app's mode.
abstract final class FocusArea {
  static const cycle = 'Cycle Tracking';
  static const symptoms = 'Symptom Insights';
  static const pregnancy = 'Pregnancy Journey';
  static const all = [cycle, symptoms, pregnancy];
}

/// The 8 screens of the reference, in order.
enum OnboardingStep {
  welcome,
  lastPeriod,
  cycleLength,
  goals,
  reminders,
  focus,
  assistant,
  ready,
}

/// Answers collected so far. Nothing is saved until "Go to My Dashboard".
class OnboardingDraft {
  DateTime? lastPeriod;
  int cycleLength = 28;
  int periodLength = 5;
  final Set<String> goals = {HealthGoals.track};
  bool remindersOptIn = false;
  String focus = FocusArea.cycle;

  static const steps = OnboardingStep.values;

  /// "1 / 8" counter of the reference (welcome and ready have none).
  static int? counterOf(OnboardingStep s) => switch (s) {
    OnboardingStep.welcome || OnboardingStep.ready => null,
    _ => s.index,
  };

  /// The app mode stored in AppState.goal.
  String get goal => switch (focus) {
    FocusArea.pregnancy => Goals.pregnancy,
    FocusArea.symptoms => Goals.body,
    _ => goals.contains(HealthGoals.pregnancy) ? Goals.trying : Goals.track,
  };

  bool get isPregnancy => goal == Goals.pregnancy;

  /// The first period start to save (none for a pregnancy journey).
  DateTime? get savedStart => isPregnancy ? null : lastPeriod;

  /// No estimates until a period date exists.
  bool get energyMode => savedStart == null;

  CycleEngine previewEngine() => CycleEngine(
    starts: [?savedStart],
    cycleLength: cycleLength,
    periodLength: periodLength,
    estimatesEnabled: !energyMode && !isPregnancy,
  );
}
