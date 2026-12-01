import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Goal values stored in AppState. Other screens compare against these
/// strings, so they must not change.
abstract final class Goals {
  static const track = 'Track my cycle';
  static const body = 'Understand my energy';
  static const trying = 'Trying to conceive';
  static const pregnancy = 'Follow my pregnancy';
}

/// Health goals (several allowed). Reference: design/
/// reference_onboarding_v5.png.
abstract final class HealthGoals {
  static const track = 'Track my cycle';
  static const symptoms = 'Understand my symptoms';
  static const learn = 'Learn about my health';
  static const pregnancy = 'Pregnancy planning';
  static const all = [track, symptoms, learn, pregnancy];
}

/// Focus (one choice): decides the app's mode and which questions follow.
abstract final class FocusArea {
  static const cycle = 'Cycle Tracking';
  static const symptoms = 'Symptom Insights';
  static const pregnancy = 'Pregnancy Journey';
  static const all = [cycle, symptoms, pregnancy];
}

/// Answers of the cycle regularity question.
abstract final class Patterns {
  static const regular = 'Regular';
  static const irregular = 'Irregular';
  static const none = 'No periods right now';
}

/// Every screen the flow can show. [OnboardingDraft.steps] picks the ones
/// that apply to the current answers (the branching logic).
enum OnboardingStep {
  welcome,
  privacy,
  name,
  greet,
  focus,
  goals,
  tryingFeeling,
  tryingTiming,
  tryingDuration,
  dueDate,
  regularity,
  lastPeriod,
  periodLength,
  cycleLength,
  feel,
  reminders,
  assistant,
  ready,
}

/// Answers collected so far. Nothing is saved until "Go to My Dashboard".
class OnboardingDraft {
  bool consentData = false;
  bool consentEstimates = false;
  String name = '';
  String focus = FocusArea.cycle;
  final Set<String> goals = {HealthGoals.track};
  String tryingFeeling = '';
  String tryingTiming = '';
  String tryingDuration = '';
  DateTime? dueDate;
  String? pattern;
  DateTime? lastPeriod;
  int periodLength = 5;
  int cycleLength = 28;
  final Set<String> symptoms = {};
  bool remindersOptIn = false;

  bool get agreed => consentData && consentEstimates;

  /// The app mode stored in AppState.goal.
  String get goal => switch (focus) {
    FocusArea.pregnancy => Goals.pregnancy,
    FocusArea.symptoms => Goals.body,
    _ => goals.contains(HealthGoals.pregnancy) ? Goals.trying : Goals.track,
  };

  bool get isTrying => goal == Goals.trying;
  bool get isPregnancy => goal == Goals.pregnancy;
  bool get hasPeriods => !isPregnancy && pattern != Patterns.none;

  /// The first period start to save (none when pregnant or no periods).
  DateTime? get savedStart => hasPeriods ? lastPeriod : null;

  /// No estimates without a date, or while the cycle is irregular.
  bool get energyMode => savedStart == null || pattern != Patterns.regular;

  /// The screens for the current answers, in order.
  List<OnboardingStep> get steps => [
    OnboardingStep.welcome,
    OnboardingStep.privacy,
    OnboardingStep.name,
    if (name.trim().isNotEmpty) OnboardingStep.greet,
    OnboardingStep.focus,
    if (!isPregnancy) OnboardingStep.goals,
    if (isTrying) ...[
      OnboardingStep.tryingFeeling,
      OnboardingStep.tryingTiming,
      OnboardingStep.tryingDuration,
    ],
    if (isPregnancy)
      OnboardingStep.dueDate
    else ...[
      OnboardingStep.regularity,
      if (pattern != Patterns.none) ...[
        OnboardingStep.lastPeriod,
        OnboardingStep.periodLength,
        OnboardingStep.cycleLength,
      ],
    ],
    OnboardingStep.feel,
    OnboardingStep.reminders,
    OnboardingStep.assistant,
    OnboardingStep.ready,
  ];

  /// Full-screen moments without the top bar.
  static bool isMoment(OnboardingStep s) =>
      s == OnboardingStep.welcome ||
      s == OnboardingStep.greet ||
      s == OnboardingStep.ready;

  /// "n / total" for the top bar, counted on the current path.
  (int, int) counterOf(OnboardingStep step) {
    final counted = steps.where((s) => !isMoment(s)).toList();
    return (counted.indexOf(step) + 1, counted.length);
  }

  /// Section of a step, for the page dots (About you, Goal, Cycle, Today).
  static int sectionOf(OnboardingStep s) => switch (s) {
    OnboardingStep.welcome ||
    OnboardingStep.privacy ||
    OnboardingStep.name ||
    OnboardingStep.greet => 0,
    OnboardingStep.focus ||
    OnboardingStep.goals ||
    OnboardingStep.tryingFeeling ||
    OnboardingStep.tryingTiming ||
    OnboardingStep.tryingDuration ||
    OnboardingStep.dueDate => 1,
    OnboardingStep.regularity ||
    OnboardingStep.lastPeriod ||
    OnboardingStep.periodLength ||
    OnboardingStep.cycleLength => 2,
    _ => 3,
  };

  CycleEngine previewEngine() => CycleEngine(
    starts: [?savedStart],
    cycleLength: cycleLength,
    periodLength: periodLength,
    estimatesEnabled: !energyMode && !isPregnancy,
  );
}
