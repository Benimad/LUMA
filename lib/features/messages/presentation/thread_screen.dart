// Petaly's own conversations (DESIGN.md 30): Flo's proactive assistant
// chats, scripted and local. Bubbles appear one by one with a typing pill;
// symptom check-ins offer quick replies (Mild / Strong / Very strong) and
// answer each; every thread ends with "Ask Petaly more" and "Thanks".

import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/domain/services/luma_threads.dart';
import 'package:cycle_app/features/messages/presentation/ask_screen.dart';
import 'package:cycle_app/features/pregnancy/presentation/pregnancy_copy.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/features/today/presentation/widgets/daily_insights.dart'
    show phaseSlides;
import 'package:cycle_app/l10n/l10n.dart';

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

const _phaseArt = {
  Phase.menstruation: 'drop',
  Phase.follicular: 'seedling',
  Phase.fertile: 'blossom',
  Phase.ovulation: 'sparkles',
  Phase.luteal: 'moon',
};

enum Strength { mild, strong, severe }

/// What a thread says.
class ThreadScript {
  const ThreadScript({
    required this.title,
    required this.art,
    required this.preview,
    required this.intro,
    required this.question,
    this.replies = const {},
  });

  final String title;
  final String art;
  final String preview;
  final List<String> intro;

  /// What "Ask Petaly more" asks.
  final String question;

  /// Quick replies and Petaly's answers to them.
  final Map<Strength, List<String>> replies;
}

String _tip(AppLocalizations l, String symptom) => switch (symptom) {
  'Cramps' => l.msgTipCramps,
  'Headache' => l.msgTipHeadache,
  'Bloating' => l.msgTipBloating,
  'Fatigue' => l.msgTipFatigue,
  'Acne' => l.msgTipAcne,
  'Back pain' => l.msgTipBackPain,
  'Nausea' => l.msgTipNausea,
  _ => l.msgTipCravings,
};

ThreadScript scriptFor(AppLocalizations l, LumaThread t) {
  switch (t.kind) {
    case ThreadKind.phase:
      final p = t.phase!;
      final slides = phaseSlides(l, p);
      return ThreadScript(
        title: switch (p) {
          Phase.menstruation => l.msgThPeriod,
          Phase.follicular => l.msgThFollicular,
          Phase.fertile => l.msgThFertile,
          Phase.ovulation => l.msgThOvulation,
          Phase.luteal => l.msgThLuteal,
        },
        art: _phaseArt[p]!,
        preview: slides.first.body,
        intro: [for (final s in slides) s.body],
        question: l.askSuggestToday,
      );
    case ThreadKind.symptom:
      final name = symptomLabel(l, t.symptom!);
      final tip = _tip(l, t.symptom!);
      return ThreadScript(
        title: l.msgSymTitle(name),
        art: _symptomArt[t.symptom!] ?? 'thinking',
        preview: l.msgSymPreview,
        intro: [l.msgSymIntro(name), l.msgSymAsk],
        question: l.tdAskSymptomQ(name),
        replies: {
          Strength.mild: [l.msgRespMild, tip],
          Strength.strong: [l.msgRespStrong, tip],
          Strength.severe: [l.msgRespSevere],
        },
      );
    case ThreadKind.pregnancyWeek:
      final copy = weekCopy(l, t.week!);
      return ThreadScript(
        title: l.pgWeek(t.week!),
        art: 'baby',
        preview: copy.baby,
        intro: [copy.baby, copy.body, copy.tip],
        question: l.pgAskQ(t.week!),
      );
    case ThreadKind.ttcTest:
      return ThreadScript(
        title: l.ttcTestNow,
        art: 'calendar',
        preview: l.ttcTestNowBody,
        intro: [l.ttcTestNowBody],
        question: l.askSuggestNormal,
      );
  }
}

class ThreadScreen extends StatefulWidget {
  const ThreadScreen({super.key, required this.state, required this.thread});

  final AppState state;
  final LumaThread thread;

  @override
  State<ThreadScreen> createState() => _ThreadScreenState();
}

class _ThreadScreenState extends State<ThreadScreen> {
  static const _beat = Duration(milliseconds: 750);

  /// Everything said so far: (fromUser, text).
  final _said = <(bool, String)>[];
  final _queue = <String>[];
  final _scroll = ScrollController();
  Timer? _timer;
  bool _started = false;
  Strength? _picked;

  @override
  void initState() {
    super.initState();
    // After the first frame: saving notifies AppState listeners, which
    // must not happen while the route is being built.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.state.markThreadRead(widget.thread.id),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _say(scriptFor(context.l10n, widget.thread).intro);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  bool get _typing => _queue.isNotEmpty;

  /// Queues Petaly's bubbles; with reduced motion they appear at once.
  void _say(List<String> lines) {
    if (MediaQuery.of(context).disableAnimations) {
      setState(() => _said.addAll([for (final s in lines) (false, s)]));
      return;
    }
    _queue.addAll(lines);
    _next();
  }

  void _next() {
    _timer?.cancel();
    if (_queue.isEmpty) return;
    _timer = Timer(_beat, () {
      if (!mounted) return;
      setState(() => _said.add((false, _queue.removeAt(0))));
      _toBottom();
      _next();
    });
    setState(() {});
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _pick(Strength s, String label, ThreadScript script) {
    HapticFeedback.selectionClick();
    setState(() {
      _picked = s;
      _said.add((true, label));
    });
    _say(script.replies[s]!);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final script = scriptFor(l, widget.thread);
    final needsReply = script.replies.isNotEmpty && _picked == null;
    final done = !_typing && !needsReply;
    final replyLabels = {
      Strength.mild: l.msgMild,
      Strength.strong: l.msgStrong,
      Strength.severe: l.msgSevere,
    };
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const BlushBackground(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Row(
                    children: [
                      Tooltip(
                        message: MaterialLocalizations.of(
                          context,
                        ).backButtonTooltip,
                        child: LumaIconButton(
                          icon: PhosphorIconsRegular.caretLeft,
                          semanticLabel: l.commonBack,
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      _Disc(art: script.art, size: 36),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            script.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.titleSmall.copyWith(
                              color: settingsTitleColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: _scroll,
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                    children: [
                      for (final (mine, text) in _said)
                        _Bubble(mine: mine, text: text),
                      if (_typing) _Typing(label: l.msgTyping),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: needsReply && !_typing
                        ? Wrap(
                            key: const ValueKey('replies'),
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final MapEntry(key: s, value: label)
                                  in replyLabels.entries)
                                _ReplyPill(
                                  label: label,
                                  onTap: () => _pick(s, label, script),
                                ),
                            ],
                          )
                        : done
                        ? Column(
                            key: const ValueKey('done'),
                            children: [
                              LumaButton(
                                label: l.msgAskMore,
                                arrow: false,
                                icon: PhosphorIconsRegular.sparkle,
                                onPressed: () =>
                                    Navigator.of(context).pushReplacement(
                                      CupertinoPageRoute<void>(
                                        builder: (_) => AskScreen(
                                          state: widget.state,
                                          initialQuestion: script.question,
                                        ),
                                      ),
                                    ),
                              ),
                              LumaButton.text(
                                label: l.msgThanks,
                                onPressed: () =>
                                    Navigator.of(context).maybePop(),
                              ),
                            ],
                          )
                        : const SizedBox(key: ValueKey('wait'), height: 48),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Disc extends StatelessWidget {
  const _Disc({required this.art, this.size = 44});

  final String art;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: settingsRoseSoft,
      border: Border.all(color: Colors.white, width: 2),
    ),
    child: LumaEmoji(art, size: size * 0.58, pink: art == 'calendar'),
  );
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.mine, required this.text});

  final bool mine;
  final String text;

  @override
  Widget build(BuildContext context) {
    const r = Radius.circular(20);
    const tail = Radius.circular(6);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: mine
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.78,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: ShapeDecoration(
              color: mine
                  ? AppColors.primary
                  : Colors.white.withValues(alpha: 0.9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.only(
                  topStart: r,
                  topEnd: r,
                  bottomStart: mine ? r : tail,
                  bottomEnd: mine ? tail : r,
                ),
              ),
              shadows: mine
                  ? null
                  : const [
                      BoxShadow(
                        color: Color(0x147A2E52),
                        blurRadius: 14,
                        offset: Offset(0, 6),
                      ),
                    ],
            ),
            child: Text(
              text,
              style: AppText.body.copyWith(
                color: mine ? Colors.white : AppColors.plum,
                height: 1.45,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Typing extends StatelessWidget {
  const _Typing({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: lumaFrost(radius: 18),
      child: Semantics(
        liveRegion: true,
        child: Text(
          label,
          style: AppText.caption.copyWith(color: settingsBodyColor),
        ),
      ),
    ),
  );
}

class _ReplyPill extends StatelessWidget {
  const _ReplyPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: LumaPressable(
      pressedScale: 0.95,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadii.pillBorder,
          border: Border.all(color: AppColors.primary, width: 1.5),
        ),
        child: Text(
          label,
          style: AppText.label.copyWith(color: AppColors.primary),
        ),
      ),
    ),
  );
}

/// One row of the "From Petaly" list.
class ThreadRow extends StatelessWidget {
  const ThreadRow({
    super.key,
    required this.script,
    required this.date,
    required this.unread,
    required this.onTap,
  });

  final ThreadScript script;
  final String date;
  final bool unread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      button: true,
      label: [
        script.title,
        if (unread) l.msgUnread,
        date,
        script.preview,
      ].join('. '),
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Disc(art: script.art),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            script.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.label.copyWith(
                              color: settingsTitleColor,
                              fontWeight: unread
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          date,
                          style: AppText.caption.copyWith(
                            color: settingsBodyColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            script.preview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.bodySmall.copyWith(
                              color: settingsBodyColor,
                            ),
                          ),
                        ),
                        if (unread)
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                              start: 8,
                              top: 6,
                            ),
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: settingsRose,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
