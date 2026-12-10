// "Ask Petaly" (DESIGN.md 23): the one feature's second half. She asks
// "why do I feel like this today?" and gets a short, education-only answer
// built from an anonymous summary of her own logs. The chat lives in memory
// only; the first question asks for consent; free users get a daily limit.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:g1455/g1455.dart' as g;

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/ai/ask_service.dart';
import 'package:cycle_app/domain/services/ask_context.dart';
import 'package:cycle_app/features/premium/presentation/premium_screen.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

/// The suggested first questions, in the user's language.
List<String> askSuggestions(AppLocalizations l) => [
  l.askSuggestToday,
  l.askSuggestTired,
  l.askSuggestNormal,
  l.askSuggestCravings,
];

String askErrorText(AppLocalizations l, AskError e) => switch (e) {
  AskError.notConfigured => l.askErrNotConfigured,
  AskError.busy => l.askErrBusy,
  AskError.offline => l.askErrOffline,
  AskError.failed => l.askErrFailed,
};

class AskScreen extends StatefulWidget {
  const AskScreen({
    super.key,
    required this.state,
    this.service,
    this.initialQuestion,
  });

  final AppState state;

  /// Defaults to [AskService.instance] (tests pass a fake).
  final AskService? service;

  /// A suggestion tapped on the Messages hub: asked right away.
  final String? initialQuestion;

  @override
  State<AskScreen> createState() => _AskScreenState();
}

class _AskScreenState extends State<AskScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _messages = <AskMessage>[];

  /// The newest answer, so the list can show its first line (not its end).
  final _answerKey = GlobalKey();
  bool _busy = false;
  AskError? _error;

  AppState get _s => widget.state;

  @override
  void initState() {
    super.initState();
    _input.addListener(() => setState(() {}));
    final q = widget.initialQuestion;
    if (q != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _send(q);
      });
    }
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    });
  }

  /// Scrolls so the new answer starts at the top: she reads it from its
  /// first line, then scrolls down.
  void _toAnswerStart() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final c = _answerKey.currentContext;
      if (c == null || !c.mounted) return;
      Scrollable.ensureVisible(
        c,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    });
  }

  Future<void> _send(String raw) async {
    final question = raw.trim();
    if (question.isEmpty || _busy || !_s.canAsk) return;
    if (!_s.aiConsent) {
      final ok = await showAskConsent(context);
      if (ok != true || !mounted) return;
      await _s.setAiConsent(true);
      if (!mounted) return;
    }
    final language = Localizations.localeOf(context).languageCode;
    final history = List<AskMessage>.of(_messages);
    HapticFeedback.selectionClick();
    setState(() {
      _messages.add(AskMessage(fromUser: true, text: question));
      _busy = true;
      _error = null;
      _input.clear();
    });
    _toBottom();
    try {
      final answer = await (widget.service ?? AskService.instance).ask(
        question: question,
        language: language,
        context: buildAskContext(
          engine: _s.engine,
          logs: _s.logs,
          goal: _s.goal,
          energyMode: _s.energyMode,
          today: DateTime.now(),
          dueDate: _s.dueDate,
        ),
        history: history,
      );
      if (!mounted) return;
      setState(() => _messages.add(AskMessage(fromUser: false, text: answer)));
      _toAnswerStart();
      await _s.recordAsk();
    } on AskException catch (e) {
      if (mounted) setState(() => _error = e.error);
      if (mounted) _toBottom();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _newChat() {
    HapticFeedback.selectionClick();
    setState(() {
      _messages.clear();
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return ListenableBuilder(
      listenable: _s,
      builder: (context, _) => Scaffold(
        backgroundColor: AppColors.cream,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const BlushBackground(flowers: false),
            SafeArea(
              child: Column(
                children: [
                  _header(l),
                  Expanded(
                    // SelectionArea keeps answers copyable without stealing
                    // the vertical drag (SelectableText did: no scrolling).
                    child: SelectionArea(
                      child: ListView(
                        controller: _scroll,
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                        children: [
                          if (_messages.isEmpty && !_busy) _empty(l),
                          for (final (i, m) in _messages.indexed)
                            _Bubble(
                              key: i == _messages.length - 1 && !m.fromUser
                                  ? _answerKey
                                  : null,
                              message: m,
                            ),
                          if (_busy) const _Thinking(),
                          if (_error != null)
                            _Note(text: askErrorText(l, _error!), error: true),
                        ],
                      ),
                    ),
                  ),
                  _footer(l),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(AppLocalizations l) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
    child: Row(
      children: [
        Tooltip(
          message: MaterialLocalizations.of(context).backButtonTooltip,
          child: LumaIconButton(
            icon: Ix.chevronLeft,
            semanticLabel: l.commonBack,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              l.askTitle,
              textAlign: TextAlign.center,
              style: AppText.editorialSmall,
            ),
          ),
        ),
        // Keeps the title centred when there is nothing to reset.
        SizedBox(
          width: 44,
          child: _messages.isEmpty
              ? null
              : LumaIconButton(
                  icon: Ix.undo,
                  semanticLabel: l.askNewChat,
                  onPressed: _busy ? null : _newChat,
                ),
        ),
      ],
    ),
  );

  Widget _empty(AppLocalizations l) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      children: [
        const LumaScene('ask', height: 170, width: 220),
        const SizedBox(height: 6),
        Text(
          l.askIntro,
          textAlign: TextAlign.center,
          style: AppText.editorialSmall.copyWith(fontSize: 22, height: 1.25),
        ),
        const SizedBox(height: 6),
        Text(
          l.askEducation,
          textAlign: TextAlign.center,
          style: AppText.caption.copyWith(color: settingsBodyColor),
        ),
        const SizedBox(height: 22),
        for (final q in askSuggestions(l))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AskSuggestion(
              text: q,
              onTap: _s.canAsk ? () => _send(q) : null,
            ),
          ),
      ],
    ),
  );

  Widget _footer(AppLocalizations l) {
    if (!_s.canAsk) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: lumaFrost(radius: 22),
          child: Column(
            children: [
              Text(
                l.askLimit,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: settingsTitleColor),
              ),
              const SizedBox(height: 12),
              LumaButton(
                label: l.svPremiumCta,
                onPressed: () => openPremium(context, _s),
              ),
            ],
          ),
        ),
      );
    }
    final canSend = _input.text.trim().isNotEmpty && !_busy;
    final left = freeAsksPerDay - _s.asksToday;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(18, 4, 6, 4),
            decoration: lumaFrost(radius: 28),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    minLines: 1,
                    maxLines: 4,
                    maxLength: 500,
                    textInputAction: TextInputAction.send,
                    onSubmitted: _send,
                    style: AppText.body.copyWith(color: AppColors.plum),
                    decoration: InputDecoration(
                      hintText: l.askHint,
                      hintStyle: AppText.body.copyWith(
                        color: AppColors.plumSoft,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      counterText: '',
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Semantics(
                  button: true,
                  enabled: canSend,
                  label: l.askSend,
                  excludeSemantics: true,
                  child: LumaPressable(
                    pressedScale: 0.92,
                    onPressed: canSend ? () => _send(_input.text) : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: canSend ? LumaGloss.rose : LumaGloss.blush,
                      ),
                      // Points "up": no mirroring needed in RTL.
                      child: LumaIcon(
                        Ix.arrowUp,
                        size: 20,
                        color: canSend
                            ? LumaGloss.ink
                            : LumaGloss.ink.withValues(alpha: 0.35),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Two quiet facts with their own icons; they wrap on narrow
          // screens and long languages.
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 4,
            children: [
              if (!_s.isPremium)
                _FooterFact(icon: Ix.clock, text: l.askLeft(left)),
              _FooterFact(icon: Ix.shieldCheck, text: l.askNotSaved),
            ],
          ),
        ],
      ),
    );
  }
}

/// A tappable suggested question (Ask screen and Messages hub).
class _FooterFact extends StatelessWidget {
  const _FooterFact({required this.icon, required this.text});

  final Ix icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      LumaIcon(icon, size: 14, color: settingsBodyColor),
      const SizedBox(width: 5),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Text(
          text,
          style: AppText.caption.copyWith(color: settingsBodyColor),
        ),
      ),
    ],
  );
}

class AskSuggestion extends StatelessWidget {
  const AskSuggestion({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      child: LumaPressable(
        pressedScale: 0.98,
        onPressed: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: lumaFrost(radius: 18),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: settingsRoseSoft,
                ),
                child: LumaIcon(
                  Ix.bold('sparkle'),
                  size: 14,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: AppText.label.copyWith(color: settingsTitleColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({super.key, required this.message});

  final AskMessage message;

  @override
  Widget build(BuildContext context) {
    final mine = message.fromUser;
    final r = const Radius.circular(20);
    final tail = const Radius.circular(6);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: mine
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!mine) ...[const _LumaDot(), const SizedBox(width: 8)],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.78,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: mine
                  ? BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: r,
                        topEnd: r,
                        bottomStart: r,
                        bottomEnd: tail,
                      ),
                    )
                  : ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.86),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusDirectional.only(
                          topStart: r,
                          topEnd: r,
                          bottomStart: tail,
                          bottomEnd: r,
                        ),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x147A2E52),
                          blurRadius: 14,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
              child: Text(
                message.text,
                style: AppText.body.copyWith(
                  color: mine ? Colors.white : AppColors.plum,
                  height: 1.45,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LumaDot extends StatelessWidget {
  const _LumaDot();

  @override
  Widget build(BuildContext context) => Container(
    width: 30,
    height: 30,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      color: settingsRoseSoft,
    ),
    child: const LumaEmoji('sparkles', size: 18),
  );
}

class _Thinking extends StatelessWidget {
  const _Thinking();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        const _LumaDot(),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: lumaFrost(radius: 18),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: settingsRose,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                context.l10n.askThinking,
                style: AppText.caption.copyWith(color: settingsBodyColor),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Note extends StatelessWidget {
  const _Note({required this.text, this.error = false});

  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Semantics(
      liveRegion: true,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppText.caption.copyWith(
          color: error ? AppColors.error : settingsBodyColor,
        ),
      ),
    ),
  );
}

/// The one-time consent before the first question goes to the AI provider.
Future<bool?> showAskConsent(BuildContext context) => g.showGlassSheet<bool>(
  context: context,
  builder: (c) {
    final l = c.l10n;
    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LumaEmoji('shield', size: 54),
              const SizedBox(height: 10),
              Text(
                l.askConsentTitle,
                textAlign: TextAlign.center,
                style: AppText.hero.copyWith(fontSize: 22),
              ),
              const SizedBox(height: 8),
              Text(
                l.askConsentBody,
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: settingsBodyColor),
              ),
              const SizedBox(height: 18),
              LumaButton(
                label: l.askConsentAgree,
                onPressed: () => Navigator.of(c).pop(true),
              ),
              const SizedBox(height: 4),
              LumaButton.text(
                label: l.askConsentNotNow,
                onPressed: () => Navigator.of(c).pop(false),
              ),
            ],
          ),
        ),
      ),
    );
  },
);
