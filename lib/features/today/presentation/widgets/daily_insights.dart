// "My daily insights" (DESIGN.md 24): the Flo-style row of story cards,
// in Petaly's look. First a "Log your symptoms" card, then cards that follow
// the phase (symptoms to expect, chance of pregnancy), then the guides and
// patterns shortcuts. Story cards open a full-screen story; a seen story's
// rose ring fades for the rest of the day.

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/entities/day_log.dart' show DayLog;
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/day_log/presentation/day_sheet.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/domain/services/cycle_recap.dart';
import 'package:cycle_app/domain/services/pregnancy.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_copy.dart';
import 'package:cycle_app/l10n/l10n.dart';

typedef StorySlide = ({String title, String body});

/// One story: the card on Today and its slides.
class InsightStory {
  const InsightStory({
    required this.id,
    required this.label,
    required this.emoji,
    required this.tint,
    required this.slides,
    this.badge,
    this.question,
    this.value,
    this.level,
    this.fromLog = false,
    this.icon,
  });

  final String id;
  final String label;
  final String emoji;
  final Color tint;
  final List<StorySlide> slides;

  /// A short value on the card (the chance level).
  final String? badge;

  /// What "Ask Petaly about it" asks (default: why do I feel like this).
  final String? question;

  /// Body cards ("Energy: Rising"): the value in Fraunces, a 1-5 level
  /// drawn as dots, and whether the value comes from today's log.
  final String? value;
  final int? level;
  final bool fromLog;
  final Ix? icon;
}

/// Energy, sleep and mood for today (DESIGN.md 44): what many people feel
/// in this phase, or what was logged today when there is something.
List<InsightStory> bodyStories(AppLocalizations l, Phase phase, DayLog? log) {
  final g = switch (phase) {
    Phase.menstruation => 0,
    Phase.follicular => 1,
    Phase.fertile || Phase.ovulation => 2,
    Phase.luteal => 3,
  };
  final moods = log?.moods ?? const <String>{};
  final symptoms = log?.symptoms ?? const <String>{};
  final other = log?.other ?? const <String>{};
  final estimate = (title: l.tdStEstimateT, body: l.tdStEstimateB);

  InsightStory story({
    required String key,
    required String label,
    required Ix icon,
    required Color tint,
    required String phaseValue,
    required String body,
    required String question,
    int? phaseLevel,
    (String, int?)? logged,
  }) {
    final value = logged?.$1 ?? phaseValue;
    return InsightStory(
      id: 'body-$key-$g',
      label: label,
      emoji: key,
      tint: tint,
      icon: icon,
      value: value,
      level: logged != null ? logged.$2 : phaseLevel,
      fromLog: logged != null,
      question: question,
      slides: [(title: '$label: $value', body: body), estimate],
    );
  }

  final energy = moods.contains('energetic')
      ? (moodLabel(l, 'energetic'), 5)
      : symptoms.contains('Fatigue')
      ? (symptomLabel(l, 'Fatigue'), 1)
      : null;
  final sleep = symptoms.contains('Insomnia')
      ? (symptomLabel(l, 'Insomnia'), 1)
      : other.contains('Poor sleep')
      ? (otherLabel(l, 'Poor sleep'), 2)
      : null;
  final feeling = moods.where((m) => m != 'energetic').firstOrNull;
  return [
    story(
      key: 'energy',
      label: l.bdEnergy,
      icon: Ix.bulk('flash'),
      tint: const Color(0xFFF6C9A8),
      phaseValue: [l.bdEnergyV0, l.bdEnergyV1, l.bdEnergyV2, l.bdEnergyV3][g],
      phaseLevel: const [2, 4, 5, 3][g],
      body: [l.bdEnergyB0, l.bdEnergyB1, l.bdEnergyB2, l.bdEnergyB3][g],
      question: l.bdAskEnergy,
      logged: energy,
    ),
    story(
      key: 'sleep',
      label: l.bdSleep,
      icon: Ix.bulk('moon'),
      tint: const Color(0xFFD9CCF0),
      phaseValue: [l.bdSleepV0, l.bdSleepV1, l.bdSleepV2, l.bdSleepV3][g],
      phaseLevel: const [2, 4, 4, 3][g],
      body: [l.bdSleepB0, l.bdSleepB1, l.bdSleepB2, l.bdSleepB3][g],
      question: l.bdAskSleep,
      logged: sleep,
    ),
    story(
      key: 'mood',
      label: l.bdMood,
      icon: Ix.bulk('emoji_happy'),
      tint: const Color(0xFFF6C6D6),
      phaseValue: [l.bdMoodV0, l.bdMoodV1, l.bdMoodV2, l.bdMoodV3][g],
      body: [l.bdMoodB0, l.bdMoodB1, l.bdMoodB2, l.bdMoodB3][g],
      question: l.bdAskMood,
      logged: feeling == null ? null : (moodLabel(l, feeling), null),
    ),
  ];
}

/// "Your last cycle in review" (DESIGN.md 35): Wrapped-style slides.
InsightStory recapStory(AppLocalizations l, CycleRecap r) {
  final inRange = r.length >= 21 && r.length <= 35;
  return InsightStory(
    id: 'recap-${dateKey(r.start)}',
    label: l.rcCard,
    emoji: 'party',
    tint: AppColors.phaseFollicular,
    question: l.askSuggestNormal,
    slides: [
      (
        title: l.rcLengthT(r.length),
        body: inRange ? l.rcInRange : l.rcOutRange,
      ),
      if (r.periodDays != null)
        (title: l.rcPeriodT(r.periodDays!), body: l.rcPeriodBody),
      (title: l.rcLoggedT(r.loggedDays), body: l.rcLoggedBody),
      if (r.topSymptom != null)
        (
          title: l.rcSymptomT(symptomLabel(l, r.topSymptom!)),
          body: l.rcSymptomB(r.topSymptomCount),
        ),
      if (r.topMood != null)
        (title: l.rcMoodT(moodLabel(l, r.topMood!)), body: l.rcMoodBody),
      (title: l.rcEndT, body: l.rcEndB),
    ],
  );
}

/// "This week" of the pregnancy: baby, body, tip, when to call for help.
InsightStory pregnancyStory(AppLocalizations l, int week) {
  final copy = weekCopy(l, week);
  return InsightStory(
    id: 'pregnancy-$week',
    label: l.pgThisWeek,
    emoji: 'baby',
    tint: AppColors.phaseFertile,
    badge: l.pgWeek(week),
    question: l.pgAskQ(week),
    slides: [
      (title: l.pgYourBaby, body: copy.baby),
      (title: l.pgYourBody, body: copy.body),
      (title: l.pgTip, body: copy.tip),
      (title: l.pgWarnTitle, body: l.pgWarn),
    ],
  );
}

enum PregnancyChance { low, medium, high }

/// The estimated chance from the day type (never contraception).
PregnancyChance chanceFor(DayType t) => switch (t) {
  DayType.ovulation => PregnancyChance.high,
  DayType.fertile => PregnancyChance.medium,
  _ => PregnancyChance.low,
};

String chanceLabel(AppLocalizations l, PregnancyChance c) => switch (c) {
  PregnancyChance.low => l.tdChanceLow,
  PregnancyChance.medium => l.tdChanceMedium,
  PregnancyChance.high => l.tdChanceHigh,
};

const _phaseEmoji = {
  Phase.menstruation: 'drop',
  Phase.follicular: 'seedling',
  Phase.fertile: 'blossom',
  Phase.ovulation: 'sparkles',
  Phase.luteal: 'moon',
};

const _phaseTint = {
  Phase.menstruation: AppColors.phaseMenstruation,
  Phase.follicular: AppColors.phaseFollicular,
  Phase.fertile: AppColors.phaseFertile,
  Phase.ovulation: AppColors.phaseOvulation,
  Phase.luteal: AppColors.phaseLuteal,
};

List<StorySlide> phaseSlides(AppLocalizations l, Phase p) {
  final estimate = (title: l.tdStEstimateT, body: l.tdStEstimateB);
  return switch (p) {
    Phase.menstruation => [
      (title: l.tdStMen1T, body: l.tdStMen1B),
      (title: l.tdStMen2T, body: l.tdStMen2B),
      (title: l.tdStMen3T, body: l.tdStMen3B),
    ],
    Phase.follicular => [
      (title: l.tdStFol1T, body: l.tdStFol1B),
      (title: l.tdStFol2T, body: l.tdStFol2B),
      (title: l.tdStFol3T, body: l.tdStFol3B),
    ],
    Phase.fertile => [
      (title: l.tdStFer1T, body: l.tdStFer1B),
      (title: l.tdStFer2T, body: l.tdStFer2B),
      estimate,
    ],
    Phase.ovulation => [
      (title: l.tdStOvu1T, body: l.tdStOvu1B),
      (title: l.tdStOvu2T, body: l.tdStOvu2B),
      estimate,
    ],
    Phase.luteal => [
      (title: l.tdStLut1T, body: l.tdStLut1B),
      (title: l.tdStLut2T, body: l.tdStLut2B),
      (title: l.tdStLut3T, body: l.tdStLut3B),
    ],
  };
}

/// The stories for today ([phase] null: energy mode or no data).
List<InsightStory> storiesFor(
  AppLocalizations l, {
  required Phase? phase,
  required DayType dayType,
  required bool showChance,
}) {
  if (phase == null) return const [];
  final chance = chanceFor(dayType);
  return [
    InsightStory(
      id: 'phase-${phase.name}',
      label: l.tdSymptomsToExpect,
      emoji: _phaseEmoji[phase]!,
      tint: _phaseTint[phase]!,
      slides: phaseSlides(l, phase),
    ),
    if (showChance)
      InsightStory(
        id: 'chance-${chance.name}',
        label: l.tdChanceTitle,
        emoji: 'heart',
        tint: AppColors.phaseFertile,
        badge: chanceLabel(l, chance),
        slides: [
          (
            title: '${l.tdChanceTitle}: ${chanceLabel(l, chance)}',
            body: chance == PregnancyChance.low
                ? l.tdChanceLowBody
                : l.tdChanceHighBody,
          ),
          (title: l.tdStEstimateT, body: l.tdStEstimateB),
        ],
      ),
  ];
}

/// Symptoms with their own 3D art in assets/emoji.
const _symptomArt = {
  'Cramps': 'cramps',
  'Headache': 'headache',
  'Bloating': 'bloating',
  'Fatigue': 'fatigue',
  'Acne': 'acne',
  'Back pain': 'backpain',
  'Nausea': 'nausea',
  'Cravings': 'cravings',
};

class DailyInsights extends StatefulWidget {
  const DailyInsights({
    super.key,
    required this.state,
    required this.today,
    required this.phase,
    required this.onOpenAdvice,
    required this.onOpenInsights,
  });

  final AppState state;
  final DateTime today;
  final Phase? phase;
  final VoidCallback onOpenAdvice;
  final VoidCallback onOpenInsights;

  @override
  State<DailyInsights> createState() => _DailyInsightsState();
}

class _DailyInsightsState extends State<DailyInsights> {
  /// Stories seen today (memory only: a fresh day shows fresh rings).
  static final _seen = <String>{};

  String _key(String id) => '${dateKey(widget.today)}/$id';

  Future<void> _open(InsightStory s) async {
    HapticFeedback.selectionClick();
    await Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 280),
        reverseTransitionDuration: const Duration(milliseconds: 220),
        pageBuilder: (_, _, _) => StoryViewer(story: s, state: widget.state),
        transitionsBuilder: (_, a, _, child) => FadeTransition(
          opacity: a,
          child: ScaleTransition(
            scale: Tween(
              begin: 0.96,
              end: 1.0,
            ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
            child: child,
          ),
        ),
      ),
    );
    if (mounted) setState(() => _seen.add(_key(s.id)));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = widget.state;
    final pregnant = s.goal == 'Follow my pregnancy';
    final due = s.dueDate;
    final recap = pregnant
        ? null
        : cycleRecap(engine: s.engine, logs: s.logs, today: widget.today);
    final stories = pregnant
        ? [
            if (due != null)
              pregnancyStory(
                l,
                PregnancyProgress.fromDue(due, widget.today).week.clamp(4, 42),
              ),
          ]
        : [
            // The review of the cycle that just ended comes first, then
            // energy, sleep and mood for today.
            if (recap != null) recapStory(l, recap),
            if (widget.phase != null && !s.energyMode)
              ...bodyStories(l, widget.phase!, s.logFor(widget.today)),
            ...storiesFor(
              l,
              phase: widget.phase,
              dayType: s.engine.typeOf(widget.today),
              showChance: !s.energyMode,
            ),
          ];
    final log = s.logFor(widget.today);
    final art = [
      for (final sym in log?.symptoms ?? const <String>{}) ?_symptomArt[sym],
    ];
    return SizedBox(
      height: 172,
      child: ListView(
        key: const ValueKey('daily-insights-row'),
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        children: [
          _LogCard(
            logged: log != null,
            art: art,
            onTap: () => showDaySheet(context, s, widget.today),
          ),
          for (final story in stories)
            if (story.value != null)
              _BodyCard(
                story: story,
                seen: _seen.contains(_key(story.id)),
                onTap: () => _open(story),
              )
            else
              _StoryCard(
                story: story,
                seen: _seen.contains(_key(story.id)),
                onTap: () => _open(story),
              ),
          // Shortcuts only when there is nothing personal to show yet.
          if (stories.isEmpty) ...[
            _LinkCard(
              label: l.todayDailyGuides,
              icon: Ix('book', style: IxStyle.bulk),
              tint: AppColors.peach,
              onTap: widget.onOpenAdvice,
            ),
            _LinkCard(
              label: l.todayPatterns,
              icon: Ix('trend_up', style: IxStyle.bulk),
              tint: AppColors.phaseFollicular,
              onTap: widget.onOpenInsights,
            ),
          ],
        ],
      ),
    );
  }
}

// One width for every card; 138 keeps long French and German words whole.
const _cardWidth = 138.0;

ShapeDecoration _cardShape({
  Color? color,
  Gradient? gradient,
  BorderSide? side,
}) => ShapeDecoration(
  color: color,
  gradient: gradient,
  shape: RoundedSuperellipseBorder(
    borderRadius: const BorderRadius.all(Radius.circular(22)),
    side: side ?? const BorderSide(color: AppColors.hairline),
  ),
  shadows: const [
    BoxShadow(color: Color(0x0F2E2530), blurRadius: 16, offset: Offset(0, 6)),
  ],
);

class _LogCard extends StatelessWidget {
  const _LogCard({
    required this.logged,
    required this.art,
    required this.onTap,
  });

  final bool logged;
  final List<String> art;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final label = logged ? l.tdLoggedToday : l.tdLogSymptoms;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: LumaPressable(
          onPressed: onTap,
          pressedScale: 0.96,
          child: Container(
            width: _cardWidth,
            padding: const EdgeInsets.all(14),
            decoration: _cardShape(color: AppColors.surface),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppText.label.copyWith(color: settingsTitleColor),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                if (art.isNotEmpty)
                  SizedBox(
                    height: 34,
                    child: Stack(
                      children: [
                        for (var i = 0; i < art.length && i < 3; i++)
                          PositionedDirectional(
                            start: i * 22.0,
                            child: Container(
                              width: 34,
                              height: 34,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: settingsRoseSoft,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: LumaEmoji(art[i], size: 20),
                            ),
                          ),
                      ],
                    ),
                  )
                else
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                      child: LumaIcon(
                        logged ? Ix.edit : Ix.plus,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({
    required this.story,
    required this.seen,
    required this.onTap,
  });

  final InsightStory story;
  final bool seen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
      child: Semantics(
        button: true,
        label: [story.label, ?story.badge].join(': '),
        excludeSemantics: true,
        child: LumaPressable(
          onPressed: onTap,
          pressedScale: 0.96,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _cardWidth,
            padding: const EdgeInsets.all(3),
            // The rose ring marks an unseen story.
            decoration: _cardShape(
              color: seen ? AppColors.hairline : settingsRose,
              side: BorderSide.none,
            ),
            child: Container(
              padding: const EdgeInsets.all(11),
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white,
                    Color.lerp(Colors.white, story.tint, 0.45)!,
                  ],
                ),
                shape: const RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.all(Radius.circular(19)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    story.label,
                    style: AppText.label.copyWith(color: settingsTitleColor),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (story.badge != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      story.badge!,
                      style: AppText.labelSmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                  const Spacer(),
                  Align(
                    alignment: AlignmentDirectional.bottomEnd,
                    child: LumaEmoji(story.emoji, size: 44),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A body card (DESIGN.md 44): tinted glass, the icon in a white disc, the
/// label, today's value in Fraunces and a five-dot level. A rose ring marks
/// it unseen, like the stories.
class _BodyCard extends StatelessWidget {
  const _BodyCard({
    required this.story,
    required this.seen,
    required this.onTap,
  });

  final InsightStory story;
  final bool seen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final level = story.level;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
      child: Semantics(
        button: true,
        label: story.fromLog
            ? '${story.label}: ${story.value}, ${l.bdFromLog}'
            : '${story.label}: ${story.value}',
        excludeSemantics: true,
        child: LumaPressable(
          onPressed: onTap,
          pressedScale: 0.96,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _cardWidth,
            padding: const EdgeInsets.all(3),
            decoration: _cardShape(
              color: seen ? AppColors.hairline : settingsRose,
              side: BorderSide.none,
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(Colors.white, story.tint, 0.55)!,
                    Color.lerp(Colors.white, story.tint, 0.15)!,
                  ],
                ),
                shape: const RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.all(Radius.circular(19)),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xE6FFFFFF),
                          shape: BoxShape.circle,
                        ),
                        child: LumaIcon(
                          story.icon ?? Ix.bulk('sparkle'),
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ),
                      const Spacer(),
                      if (story.fromLog)
                        const LumaIcon(
                          Ix.checkCircle,
                          size: 16,
                          color: AppColors.primary,
                        ),
                    ],
                  ),
                  const Spacer(),
                  // The check up top says "from your log"; the caption stays
                  // short so long languages keep the whole label.
                  Text(
                    story.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.caption.copyWith(color: AppColors.plumSoft),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    story.value!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.editorialSmall.copyWith(
                      fontSize: 18,
                      height: 22 / 18,
                    ),
                  ),
                  if (level != null) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        for (var i = 1; i <= 5; i++)
                          Container(
                            width: 14,
                            height: 5,
                            margin: const EdgeInsetsDirectional.only(end: 3),
                            decoration: BoxDecoration(
                              color: i <= level
                                  ? AppColors.primary
                                  : const Color(0x337A2E52),
                              borderRadius: AppRadii.pillBorder,
                            ),
                          ),
                      ],
                    ),
                  ] else
                    // Same height as the bar, so every value sits on one line.
                    const SizedBox(height: 13),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkCard extends StatelessWidget {
  const _LinkCard({
    required this.label,
    required this.icon,
    required this.tint,
    required this.onTap,
  });

  final String label;
  final Ix icon;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: AppSpacing.md),
      child: LumaPressable(
        onPressed: onTap,
        semanticLabel: label,
        child: Container(
          width: _cardWidth,
          padding: const EdgeInsets.all(14),
          decoration: _cardShape(color: AppColors.surface),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  LumaIconBadge(icon: icon, tint: tint, size: 40, square: true),
                  const Spacer(),
                  const LumaIcon(
                    Ix.arrowRight,
                    size: 18,
                    color: AppColors.plumSoft,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                label,
                style: AppText.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Full-screen story: segment bars, tap the end side for next and the start
/// side for previous, close disc, "Ask Petaly about it" on the last slide.
class StoryViewer extends StatefulWidget {
  const StoryViewer({super.key, required this.story, required this.state});

  final InsightStory story;
  final AppState state;

  @override
  State<StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<StoryViewer> {
  int _i = 0;

  int get _n => widget.story.slides.length;

  void _go(int delta) {
    final next = _i + delta;
    if (next < 0) return;
    if (next >= _n) {
      Navigator.of(context).maybePop();
      return;
    }
    HapticFeedback.selectionClick();
    setState(() => _i = next);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final story = widget.story;
    final slide = story.slides[_i];
    final last = _i == _n - 1;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(Colors.white, story.tint, 0.55)!,
              AppColors.cream,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: Semantics(
                  label: l.tdStoryOf(_i + 1, _n),
                  child: Row(
                    children: [
                      for (var k = 0; k < _n; k++)
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            height: 4,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: k <= _i
                                  ? AppColors.primary
                                  : Colors.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        story.label,
                        style: AppText.label.copyWith(color: settingsBodyColor),
                      ),
                    ),
                    LumaIconButton(
                      icon: Ix.close,
                      semanticLabel: l.tdStoryClose,
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    // Tap zones: start third = previous, the rest = next.
                    Positioned.fill(
                      child: Row(
                        children: [
                          Expanded(
                            child: Semantics(
                              button: true,
                              label: l.tdStoryPrev,
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => _go(rtl ? 1 : -1),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Semantics(
                              button: true,
                              label: l.tdStoryNext,
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => _go(rtl ? -1 : 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IgnorePointer(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 260),
                          child: Column(
                            key: ValueKey(_i),
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              LumaEmoji(story.emoji, size: 96),
                              const SizedBox(height: 28),
                              Text(
                                slide.title,
                                style: AppText.hero.copyWith(
                                  fontSize: 30,
                                  height: 36 / 30,
                                  color: settingsTitleColor,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                slide.body,
                                style: AppText.lead.copyWith(
                                  color: AppColors.plum,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: last ? 1 : 0,
                  child: IgnorePointer(
                    ignoring: !last,
                    child: LumaButton(
                      label: l.tdStoryAsk,
                      arrow: false,
                      icon: Ix.sparkle,
                      // Ask replaces the story; back returns to Today.
                      onPressed: () => Navigator.of(context).pushReplacement(
                        CupertinoPageRoute<void>(
                          builder: (_) => AskScreen(
                            state: widget.state,
                            initialQuestion:
                                widget.story.question ?? l.askSuggestToday,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
