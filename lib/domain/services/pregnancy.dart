import 'package:cycle_app/domain/services/cycle_engine.dart';

/// A pregnancy lasts about 280 days (40 weeks) from the first day of the
/// last period; the due date is day 280.
const pregnancyDays = 280;

/// Where the pregnancy is on [today], from the estimated due date.
class PregnancyProgress {
  const PregnancyProgress._(this.daysPregnant, this.due);

  factory PregnancyProgress.fromDue(DateTime due, DateTime today) =>
      PregnancyProgress._(
        pregnancyDays - diffDays(dateOnly(due), dateOnly(today)),
        dateOnly(due),
      );

  /// Gestational age in days (0 = first day of the last period).
  final int daysPregnant;
  final DateTime due;

  /// Completed weeks and the day within the week (0–6): "12 weeks and
  /// 3 days", as pregnancy apps and care teams say it.
  int get week => daysPregnant < 0 ? 0 : daysPregnant ~/ 7;
  int get dayOfWeek => daysPregnant < 0 ? 0 : daysPregnant % 7;

  int get trimester => week < 14
      ? 1
      : week < 28
      ? 2
      : 3;

  int daysLeft(DateTime today) => diffDays(due, dateOnly(today));

  bool get pastDue => daysPregnant > pregnancyDays;

  /// 0..1 of the 40 weeks.
  double get fraction => (daysPregnant / pregnancyDays).clamp(0.0, 1.0);
}

/// The due date for someone who is [week] completed weeks on [today].
DateTime dueFromWeek(int week, DateTime today) =>
    addDays(dateOnly(today), pregnancyDays - week * 7);

/// Baby size for a week: an emoji, a fruit key (translated at display),
/// and approximate length (cm, crown–heel from week 20) and weight (g).
typedef BabySize = ({String emoji, String fruit, double? cm, int? grams});

const _sizes = <int, BabySize>{
  4: (emoji: '🌱', fruit: 'poppySeed', cm: 0.1, grams: null),
  5: (emoji: '🌱', fruit: 'sesameSeed', cm: 0.2, grams: null),
  6: (emoji: '🫘', fruit: 'lentil', cm: 0.6, grams: null),
  7: (emoji: '🫐', fruit: 'blueberry', cm: 1.3, grams: null),
  8: (emoji: '🫒', fruit: 'olive', cm: 1.6, grams: 1),
  9: (emoji: '🍒', fruit: 'cherry', cm: 2.3, grams: 2),
  10: (emoji: '🍓', fruit: 'strawberry', cm: 3.1, grams: 4),
  11: (emoji: '🌰', fruit: 'chestnut', cm: 4.1, grams: 7),
  12: (emoji: '🥝', fruit: 'kiwi', cm: 5.4, grams: 14),
  13: (emoji: '🍋', fruit: 'lemon', cm: 7.4, grams: 23),
  14: (emoji: '🍑', fruit: 'peach', cm: 8.7, grams: 43),
  15: (emoji: '🍎', fruit: 'apple', cm: 10.1, grams: 70),
  16: (emoji: '🥑', fruit: 'avocado', cm: 11.6, grams: 100),
  17: (emoji: '🍐', fruit: 'pear', cm: 13, grams: 140),
  18: (emoji: '🫑', fruit: 'bellPepper', cm: 14.2, grams: 190),
  19: (emoji: '🥭', fruit: 'mango', cm: 15.3, grams: 240),
  20: (emoji: '🍌', fruit: 'banana', cm: 25.6, grams: 300),
  21: (emoji: '🥕', fruit: 'carrot', cm: 26.7, grams: 360),
  22: (emoji: '🍠', fruit: 'sweetPotato', cm: 27.8, grams: 430),
  23: (emoji: '🍊', fruit: 'grapefruit', cm: 28.9, grams: 500),
  24: (emoji: '🌽', fruit: 'corn', cm: 30, grams: 600),
  25: (emoji: '🥦', fruit: 'broccoli', cm: 34.6, grams: 660),
  26: (emoji: '🥬', fruit: 'lettuce', cm: 35.6, grams: 760),
  27: (emoji: '🥒', fruit: 'cucumber', cm: 36.6, grams: 875),
  28: (emoji: '🍆', fruit: 'eggplant', cm: 37.6, grams: 1000),
  29: (emoji: '🎃', fruit: 'squash', cm: 38.6, grams: 1150),
  30: (emoji: '🥥', fruit: 'coconut', cm: 39.9, grams: 1300),
  31: (emoji: '🍍', fruit: 'pineapple', cm: 41.1, grams: 1500),
  32: (emoji: '🍈', fruit: 'cantaloupe', cm: 42.4, grams: 1700),
  33: (emoji: '🥬', fruit: 'cabbage', cm: 43.7, grams: 1900),
  34: (emoji: '🎃', fruit: 'pumpkin', cm: 45, grams: 2100),
  35: (emoji: '🍈', fruit: 'honeydew', cm: 46.2, grams: 2400),
  36: (emoji: '🥬', fruit: 'romaine', cm: 47.4, grams: 2600),
  37: (emoji: '🍉', fruit: 'watermelon', cm: 48.6, grams: 2900),
  38: (emoji: '🍉', fruit: 'watermelon', cm: 49.8, grams: 3100),
  39: (emoji: '🍉', fruit: 'watermelon', cm: 50.7, grams: 3300),
  40: (emoji: '🍉', fruit: 'watermelon', cm: 51.2, grams: 3400),
  41: (emoji: '🍉', fruit: 'watermelon', cm: 51.5, grams: 3600),
  42: (emoji: '🍉', fruit: 'watermelon', cm: 51.7, grams: 3700),
};

/// The size at [week] completed weeks; before week 4 the first one.
BabySize babySize(int week) => _sizes[week.clamp(4, 42)]!;

/// Content stage (0–10) for a week: groups of weeks that share the
/// "your baby / your body / tip" text.
int pregnancyStage(int week) => switch (week) {
  <= 5 => 0,
  <= 8 => 1,
  <= 12 => 2,
  <= 16 => 3,
  <= 20 => 4,
  <= 24 => 5,
  <= 28 => 6,
  <= 32 => 7,
  <= 36 => 8,
  <= 40 => 9,
  _ => 10,
};
