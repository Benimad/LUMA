/// Which reminders the user turned on, and when (DESIGN.md 20).
/// Everything is off until the user turns it on (common pain point #7).
/// Times are minutes after midnight, local time.
class ReminderSettings {
  const ReminderSettings({
    this.periodSoon = false,
    this.periodSoonDays = 2,
    this.periodStart = false,
    this.fertile = false,
    this.dailyLog = false,
    this.dailyLogMinutes = 21 * 60,
    this.pill = false,
    this.pillMinutes = 9 * 60,
    this.cycleMinutes = 9 * 60,
    this.discreet = true,
    this.patterns = false,
  });

  /// "Your period may start in about 2 days".
  final bool periodSoon;
  final int periodSoonDays;

  /// "Has your period started?" on the most likely day.
  final bool periodStart;

  /// "Your fertile window may start today".
  final bool fertile;

  /// A daily check-in nudge.
  final bool dailyLog;
  final int dailyLogMinutes;

  /// A daily pill reminder.
  final bool pill;
  final int pillMinutes;

  /// Time of the cycle reminders (period soon, period start, fertile).
  final int cycleMinutes;

  /// Lock-screen text that says nothing about periods or fertility.
  final bool discreet;

  /// "Cramps may come back today", from the symptom patterns.
  final bool patterns;

  bool get anyOn =>
      periodSoon || periodStart || fertile || dailyLog || pill || patterns;

  ReminderSettings copyWith({
    bool? periodSoon,
    int? periodSoonDays,
    bool? periodStart,
    bool? fertile,
    bool? dailyLog,
    int? dailyLogMinutes,
    bool? pill,
    int? pillMinutes,
    int? cycleMinutes,
    bool? discreet,
    bool? patterns,
  }) => ReminderSettings(
    periodSoon: periodSoon ?? this.periodSoon,
    periodSoonDays: periodSoonDays ?? this.periodSoonDays,
    periodStart: periodStart ?? this.periodStart,
    fertile: fertile ?? this.fertile,
    dailyLog: dailyLog ?? this.dailyLog,
    dailyLogMinutes: dailyLogMinutes ?? this.dailyLogMinutes,
    pill: pill ?? this.pill,
    pillMinutes: pillMinutes ?? this.pillMinutes,
    cycleMinutes: cycleMinutes ?? this.cycleMinutes,
    discreet: discreet ?? this.discreet,
    patterns: patterns ?? this.patterns,
  );

  Map<String, dynamic> toJson() => {
    'periodSoon': periodSoon,
    'periodSoonDays': periodSoonDays,
    'periodStart': periodStart,
    'fertile': fertile,
    'dailyLog': dailyLog,
    'dailyLogMinutes': dailyLogMinutes,
    'pill': pill,
    'pillMinutes': pillMinutes,
    'cycleMinutes': cycleMinutes,
    'discreet': discreet,
    'patterns': patterns,
  };

  static ReminderSettings fromJson(Map<String, dynamic> j) => ReminderSettings(
    periodSoon: j['periodSoon'] as bool? ?? false,
    periodSoonDays: j['periodSoonDays'] as int? ?? 2,
    periodStart: j['periodStart'] as bool? ?? false,
    fertile: j['fertile'] as bool? ?? false,
    dailyLog: j['dailyLog'] as bool? ?? false,
    dailyLogMinutes: j['dailyLogMinutes'] as int? ?? 21 * 60,
    pill: j['pill'] as bool? ?? false,
    pillMinutes: j['pillMinutes'] as int? ?? 9 * 60,
    cycleMinutes: j['cycleMinutes'] as int? ?? 9 * 60,
    discreet: j['discreet'] as bool? ?? true,
    patterns: j['patterns'] as bool? ?? false,
  );

  @override
  bool operator ==(Object other) =>
      other is ReminderSettings &&
      other.toJson().toString() == toJson().toString();

  @override
  int get hashCode => toJson().toString().hashCode;
}
