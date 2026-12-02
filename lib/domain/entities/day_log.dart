/// Mood key (stored) -> label (shown). Keys stay stable so saved logs keep
/// working; 'sad' is shown as "Low" per DESIGN.md.
const moods = {
  'calm': 'Calm',
  'happy': 'Happy',
  'energetic': 'Energetic',
  'sad': 'Low',
  'irritable': 'Irritable',
  'anxious': 'Anxious',
  'sensitive': 'Sensitive',
  'swings': 'Mood swings',
};

/// Label for a stored mood key, falling back to the key itself.
String moodLabel(String key) =>
    moods[key] ?? '${key[0].toUpperCase()}${key.substring(1)}';

/// The core symptoms (onboarding "How do you feel today?").
const symptomList = [
  'Cramps',
  'Headache',
  'Bloating',
  'Fatigue',
  'Acne',
  'Back pain',
  'Nausea',
  'Cravings',
];

/// Chosen alone: clears the other symptoms (and is not a symptom in
/// insights).
const noSymptoms = 'Everything is fine';

/// Every symptom the daily log offers.
const allSymptoms = [
  noSymptoms,
  ...symptomList,
  'Tender breasts',
  'Abdominal pain',
  'Insomnia',
  'Dizziness',
  'Diarrhea',
  'Constipation',
  'Joint pain',
];

const flowLabels = ['None', 'Light', 'Medium', 'Heavy'];

const dischargeOptions = [
  'No discharge',
  'Creamy',
  'Watery',
  'Sticky',
  'Egg white',
  'Spotting',
  'Unusual',
];

/// "Didn't have sex" is exclusive with the other activity entries.
const noSex = "Didn't have sex";
const sexOptions = [
  noSex,
  'Protected sex',
  'Unprotected sex',
  'Masturbation',
  'High sex drive',
  'Neutral sex drive',
  'Low sex drive',
];

/// "Didn't exercise" is exclusive with the activities.
const noActivity = "Didn't exercise";
const activityOptions = [
  noActivity,
  'Walking',
  'Yoga',
  'Gym',
  'Running',
  'Cycling',
  'Swimming',
  'Dancing',
  'Team sports',
];

/// "Other" (lifestyle) factors, stored in English.
const otherOptions = [
  'Stress',
  'Poor sleep',
  'Travel',
  'Illness or injury',
  'Alcohol',
  'Meditation',
  'Breathing exercises',
  'Journaling',
  'Pelvic floor exercises',
];

const pillOptions = ['Taken on time', 'Taken late', 'Missed'];
const ovulationTestOptions = ['Positive', 'Negative', 'Unclear'];
const pregnancyTestOptions = ['Positive', 'Negative', 'Faint line'];

/// Glasses of water (250 ml) in the daily goal.
const waterGoal = 8;

/// One day of the log. Units are stored metric (kg, °C).
class DayLog {
  DayLog({
    this.ovulationTest,
    this.flow = 0,
    String? mood,
    Set<String>? moods,
    Set<String>? symptoms,
    this.note = '',
    this.discharge,
    Set<String>? sex,
    Set<String>? activity,
    this.pill,
    this.pregnancyTest,
    this.water = 0,
    this.weightKg,
    this.temperatureC,
    Set<String>? pills,
    Set<String>? other,
  }) : pills = pills ?? {},
       other = other ?? {},
       moods = moods ?? {?mood},
       symptoms = symptoms ?? {},
       sex = sex ?? {},
       activity = activity ?? {};

  int flow; // 0 none, 1 light, 2 medium, 3 heavy
  Set<String> moods;
  String? ovulationTest;
  Set<String> symptoms;
  String note;
  String? discharge;
  Set<String> sex;
  Set<String> activity;
  String? pill;
  String? pregnancyTest;
  int water;
  double? weightKg;
  double? temperatureC;

  /// Custom pills taken that day ("Other pills").
  Set<String> pills;

  /// Lifestyle factors of the day ([otherOptions]).
  Set<String> other;

  /// The first mood, for screens that show one.
  String? get mood => moods.isEmpty ? null : moods.first;

  bool get isEmpty =>
      flow == 0 &&
      ovulationTest == null &&
      moods.isEmpty &&
      symptoms.isEmpty &&
      note.trim().isEmpty &&
      discharge == null &&
      sex.isEmpty &&
      activity.isEmpty &&
      pill == null &&
      pregnancyTest == null &&
      water == 0 &&
      weightKg == null &&
      temperatureC == null &&
      pills.isEmpty &&
      other.isEmpty;

  DayLog copy() => DayLog(
    flow: flow,
    moods: Set.of(moods),
    ovulationTest: ovulationTest,
    symptoms: Set.of(symptoms),
    note: note,
    discharge: discharge,
    sex: Set.of(sex),
    activity: Set.of(activity),
    pill: pill,
    pregnancyTest: pregnancyTest,
    water: water,
    weightKg: weightKg,
    temperatureC: temperatureC,
    pills: Set.of(pills),
    other: Set.of(other),
  );

  Map<String, dynamic> toJson() => {
    'flow': flow,
    'ovulationTest': ovulationTest,
    'mood': mood, // older app versions read this key
    'moods': moods.toList(),
    'symptoms': symptoms.toList(),
    'note': note,
    'discharge': discharge,
    'sex': sex.toList(),
    'activity': activity.toList(),
    'pill': pill,
    'pregnancyTest': pregnancyTest,
    'water': water,
    'weightKg': weightKg,
    'temperatureC': temperatureC,
    'pills': pills.toList(),
    'other': other.toList(),
  };

  static Set<String> _set(Object? v) =>
      ((v as List?) ?? const []).cast<String>().toSet();

  static DayLog fromJson(Map<String, dynamic> json) => DayLog(
    ovulationTest: json['ovulationTest'] as String?,
    flow: json['flow'] as int? ?? 0,
    moods: json.containsKey('moods')
        ? _set(json['moods'])
        : {?json['mood'] as String?},
    symptoms: _set(json['symptoms']),
    note: json['note'] as String? ?? '',
    discharge: json['discharge'] as String?,
    sex: _set(json['sex']),
    activity: _set(json['activity']),
    pill: json['pill'] as String?,
    pregnancyTest: json['pregnancyTest'] as String?,
    water: json['water'] as int? ?? 0,
    weightKg: (json['weightKg'] as num?)?.toDouble(),
    temperatureC: (json['temperatureC'] as num?)?.toDouble(),
    pills: _set(json['pills']),
    other: _set(json['other']),
  );
}

/// Daily log categories (id -> title), in the default order.
const logCategories = {
  'period': 'Period',
  'mood': 'Mood',
  'symptoms': 'Symptoms',
  'discharge': 'Vaginal discharge',
  'sex': 'Sex and sex drive',
  'activity': 'Physical activity',
  'other': 'Other',
  'tests': 'Tests',
  'pills': 'Pills',
  'water': 'Water',
  'weight': 'Weight',
  'temperature': 'Basal temperature',
  'notes': 'Notes',
};

/// The period card can't be hidden: predictions depend on it.
const lockedLogCategory = 'period';

/// The user's order with unknown ids dropped and new categories appended.
List<String> resolveLogOrder(List<String> saved) => [
  for (final id in saved)
    if (logCategories.containsKey(id)) id,
  for (final id in logCategories.keys)
    if (!saved.contains(id)) id,
];

double kgToLb(double kg) => kg * 2.20462;
double lbToKg(double lb) => lb / 2.20462;
double cToF(double c) => c * 9 / 5 + 32;
double fToC(double f) => (f - 32) * 5 / 9;
