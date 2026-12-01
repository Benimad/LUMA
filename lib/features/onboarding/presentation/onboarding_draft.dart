import 'package:cycle_app/domain/services/cycle_engine.dart';

/// Goal values. They are stored as-is in AppState, and other screens compare
/// against them, so the strings must not change.
abstract final class Goals {
  static const track = 'Track my cycle';
  static const body = 'Understand my energy';
  static const trying = 'Trying to conceive';
  static const pregnancy = 'Follow my pregnancy';
}

abstract final class Patterns {
  static const regular = 'Regular';
  static const irregular = 'Irregular';
  static const none = 'No periods right now';
}

enum OnboardingStep {
  welcome,
  privacy,
  name,
  greet,
  goal,
  tryingFeeling,
  tryingTiming,
  tryingDuration,
  dueDate,
  regularity,
  lastPeriod,
  periodLength,
  cycleLength,
  feel,
  notifications,
  ready,
}

/// Answers collected so far. Nothing is saved until the last step.
class OnboardingDraft {
  bool agreed = false;
  String name = '';
  String? goal;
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

  bool get isTrying => goal == Goals.trying;
  bool get isPregnancy => goal == Goals.pregnancy;
  bool get hasPeriods => !isPregnancy && pattern != Patterns.none;

  /// The date that will be saved as the first period start.
  DateTime? get savedStart => hasPeriods ? lastPeriod : null;

  /// No estimates when we have no date or the cycle varies (energy mode).
  bool get energyMode => savedStart == null || pattern != Patterns.regular;

  List<OnboardingStep> get steps => [
    OnboardingStep.welcome,
    OnboardingStep.privacy,
    OnboardingStep.name,
    if (name.trim().isNotEmpty) OnboardingStep.greet,
    OnboardingStep.goal,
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
    OnboardingStep.notifications,
    OnboardingStep.ready,
  ];

  /// What the ready screen previews, built exactly like AppState will.
  CycleEngine previewEngine() => CycleEngine(
    starts: [?savedStart],
    cycleLength: cycleLength,
    periodLength: periodLength,
    estimatesEnabled: !energyMode && !isPregnancy,
  );

  /// Section names for the segmented progress (DESIGN.md 11).
  static const sections = ['About you', 'Your goal', 'Your cycle', 'Today'];

  /// Which section a step belongs to, or null for full-screen steps.
  static int? sectionOf(OnboardingStep s) => switch (s) {
    OnboardingStep.welcome || OnboardingStep.greet => null,
    OnboardingStep.privacy || OnboardingStep.name => 0,
    OnboardingStep.goal ||
    OnboardingStep.tryingFeeling ||
    OnboardingStep.tryingTiming ||
    OnboardingStep.tryingDuration ||
    OnboardingStep.dueDate => 1,
    OnboardingStep.regularity ||
    OnboardingStep.lastPeriod ||
    OnboardingStep.periodLength ||
    OnboardingStep.cycleLength => 2,
    OnboardingStep.feel ||
    OnboardingStep.notifications ||
    OnboardingStep.ready => 3,
  };

  /// Progress inside [step]'s section, 0..1 (the step counts as begun).
  double fractionInSection(OnboardingStep step) {
    final section = sectionOf(step);
    final inSection = steps.where((s) => sectionOf(s) == section).toList();
    final i = inSection.indexOf(step);
    return inSection.isEmpty ? 0 : (i + 1) / inSection.length;
  }
}
