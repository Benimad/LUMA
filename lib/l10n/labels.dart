// Display labels for values stored in English (DayLog, AppState goals,
// onboarding answers). The stored strings never change: only what the
// user sees is translated. Generated from lib/l10n/parts/labels.json.

import 'package:cycle_app/l10n/generated/app_localizations.dart';

/// A mood key (calm, sad…). Falls back to the value.
String moodLabel(AppLocalizations l, String value) => switch (value) {
  'calm' => l.lblMoodCalm,
  'happy' => l.lblMoodHappy,
  'energetic' => l.lblMoodEnergetic,
  'sad' => l.lblMoodLow,
  'irritable' => l.lblMoodIrritable,
  'anxious' => l.lblMoodAnxious,
  'sensitive' => l.lblMoodSensitive,
  'swings' => l.lblMoodSwings,
  _ => value,
};

/// A symptom (Cramps…). Falls back to the value.
String symptomLabel(AppLocalizations l, String value) => switch (value) {
  'Everything is fine' => l.lblSymNone,
  'Cramps' => l.lblSymCramps,
  'Headache' => l.lblSymHeadache,
  'Bloating' => l.lblSymBloating,
  'Fatigue' => l.lblSymFatigue,
  'Acne' => l.lblSymAcne,
  'Back pain' => l.lblSymBackPain,
  'Nausea' => l.lblSymNausea,
  'Cravings' => l.lblSymCravings,
  'Tender breasts' => l.lblSymTenderBreasts,
  'Abdominal pain' => l.lblSymAbdominalPain,
  'Insomnia' => l.lblSymInsomnia,
  'Dizziness' => l.lblSymDizziness,
  'Diarrhea' => l.lblSymDiarrhea,
  'Constipation' => l.lblSymConstipation,
  'Joint pain' => l.lblSymJointPain,
  _ => value,
};

/// A flow label (None, Light…). Falls back to the value.
String flowLabel(AppLocalizations l, String value) => switch (value) {
  'None' => l.lblFlowNone,
  'Light' => l.lblFlowLight,
  'Medium' => l.lblFlowMedium,
  'Heavy' => l.lblFlowHeavy,
  _ => value,
};

/// A stored option value. Falls back to the value.
String dischargeLabel(AppLocalizations l, String value) => switch (value) {
  'No discharge' => l.lblDisNone,
  'Creamy' => l.lblDisCreamy,
  'Watery' => l.lblDisWatery,
  'Sticky' => l.lblDisSticky,
  'Egg white' => l.lblDisEggWhite,
  'Spotting' => l.lblDisSpotting,
  'Unusual' => l.lblDisUnusual,
  _ => value,
};

/// A stored option value. Falls back to the value.
String sexLabel(AppLocalizations l, String value) => switch (value) {
  'Didn\'t have sex' => l.lblSexNone,
  'Protected sex' => l.lblSexProtected,
  'Unprotected sex' => l.lblSexUnprotected,
  'Masturbation' => l.lblSexMasturbation,
  'High sex drive' => l.lblSexHighDrive,
  'Neutral sex drive' => l.lblSexNeutralDrive,
  'Low sex drive' => l.lblSexLowDrive,
  _ => value,
};

/// A stored option value. Falls back to the value.
String activityLabel(AppLocalizations l, String value) => switch (value) {
  'Didn\'t exercise' => l.lblActNone,
  'Walking' => l.lblActWalking,
  'Yoga' => l.lblActYoga,
  'Gym' => l.lblActGym,
  'Running' => l.lblActRunning,
  'Cycling' => l.lblActCycling,
  'Swimming' => l.lblActSwimming,
  'Dancing' => l.lblActDancing,
  'Team sports' => l.lblActTeamSports,
  _ => value,
};

/// A stored option value. Falls back to the value.
String pillLabel(AppLocalizations l, String value) => switch (value) {
  'Taken on time' => l.lblPillOnTime,
  'Taken late' => l.lblPillLate,
  'Missed' => l.lblPillMissed,
  _ => value,
};

/// A stored option value. Falls back to the value.
String testLabel(AppLocalizations l, String value) => switch (value) {
  'Positive' => l.lblTestPositive,
  'Negative' => l.lblTestNegative,
  'Unclear' => l.lblTestUnclear,
  'Faint line' => l.lblTestFaintLine,
  _ => value,
};

/// A stored option value. Falls back to the value.
String goalLabel(AppLocalizations l, String value) => switch (value) {
  'Track my cycle' => l.lblGoalTrack,
  'Understand my energy' => l.lblGoalBody,
  'Trying to conceive' => l.lblGoalTrying,
  'Follow my pregnancy' => l.lblGoalPregnancy,
  _ => value,
};

/// A stored option value. Falls back to the value.
String healthGoalLabel(AppLocalizations l, String value) => switch (value) {
  'Track my cycle' => l.lblHealthTrack,
  'Understand my symptoms' => l.lblHealthSymptoms,
  'Learn about my health' => l.lblHealthLearn,
  'Pregnancy planning' => l.lblHealthPregnancy,
  _ => value,
};

/// A stored option value. Falls back to the value.
String focusLabel(AppLocalizations l, String value) => switch (value) {
  'Cycle Tracking' => l.lblFocusCycle,
  'Symptom Insights' => l.lblFocusSymptoms,
  'Pregnancy Journey' => l.lblFocusPregnancy,
  _ => value,
};

/// A stored option value. Falls back to the value.
String patternLabel(AppLocalizations l, String value) => switch (value) {
  'Regular' => l.lblPatternRegular,
  'Irregular' => l.lblPatternIrregular,
  'No periods right now' => l.lblPatternNone,
  _ => value,
};

String otherLabel(AppLocalizations l, String value) => switch (value) {
  'Stress' => l.lblOthStress,
  'Poor sleep' => l.lblOthPoorSleep,
  'Travel' => l.lblOthTravel,
  'Illness or injury' => l.lblOthIllness,
  'Alcohol' => l.lblOthAlcohol,
  'Meditation' => l.lblOthMeditation,
  'Breathing exercises' => l.lblOthBreathing,
  'Journaling' => l.lblOthJournaling,
  'Pelvic floor exercises' => l.lblOthPelvic,
  _ => value,
};
