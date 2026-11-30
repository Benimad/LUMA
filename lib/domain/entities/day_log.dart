/// Mood key (stored) -> label (shown). Keys stay stable so saved logs keep
/// working; 'sad' is shown as "Low" per DESIGN.md.
const moods = {
  'calm': 'Calm',
  'happy': 'Happy',
  'sad': 'Low',
  'irritable': 'Irritable',
  'anxious': 'Anxious',
};

/// Label for a stored mood key, falling back to the key itself.
String moodLabel(String key) =>
    moods[key] ?? '${key[0].toUpperCase()}${key.substring(1)}';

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

class DayLog {
  DayLog({
    this.ovulationTest,
    this.flow = 0,
    this.mood,
    Set<String>? symptoms,
    this.note = '',
  }) : symptoms = symptoms ?? {};

  int flow; // 0 none, 1 light, 2 medium, 3 heavy
  String? mood;
  String? ovulationTest;
  Set<String> symptoms;
  String note;

  bool get isEmpty =>
      flow == 0 &&
      ovulationTest == null &&
      mood == null &&
      symptoms.isEmpty &&
      note.trim().isEmpty;
}
