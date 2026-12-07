// Account & backup (DESIGN.md 32). Optional: Petaly works without it.
// Signed out: why (private backup, new phone), Apple / Google when they are
// configured, and a sign-in link by email. Signed in: backup status,
// automatic backup, back up now, restore, sign out, delete account. When
// both the phone and the account hold data at sign-in, a sheet asks which
// one to keep.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import 'package:cycle_app/application/backup_controller.dart';
import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/data/account/account_service.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/l10n/l10n.dart';

String accountErrorText(AppLocalizations l, AccountError e) => switch (e) {
  AccountError.unavailable => l.accErrUnavailable,
  AccountError.offline => l.accErrOffline,
  _ => l.accErrFailed,
};

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key, required this.controller});

  /// Null when accounts can't run here (no Supabase).
  final BackupController? controller;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _emailField = TextEditingController();
  String? _sentTo;
  String? _fieldError;
  bool _busy = false;
  int _cooldown = 0;
  Timer? _tick;
  bool _choiceOpen = false;

  BackupController? get _c => widget.controller;
  AccountService? get _service => _c?.service;

  @override
  void initState() {
    super.initState();
    _c?.addListener(_maybeAskChoice);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAskChoice());
  }

  @override
  void dispose() {
    _c?.removeListener(_maybeAskChoice);
    _emailField.dispose();
    _tick?.cancel();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() action, {String? done}) async {
    if (_busy) return;
    setState(() => _busy = true);
    final toaster = LumaToaster.of(context);
    final l = context.l10n;
    try {
      await action();
      if (done != null) toaster.show(done);
    } on AccountException catch (e) {
      if (e.error != AccountError.cancelled) {
        toaster.show(accountErrorText(l, e.error), kind: ToastKind.error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendLink() async {
    final l = context.l10n;
    final email = _emailField.text.trim();
    if (!_email.hasMatch(email)) {
      setState(() => _fieldError = l.accEmailInvalid);
      return;
    }
    setState(() => _fieldError = null);
    await _run(() async {
      await _service!.sendEmailLink(email);
      if (!mounted) return;
      setState(() => _sentTo = email);
      _startCooldown();
    });
  }

  void _startCooldown() {
    _tick?.cancel();
    setState(() => _cooldown = 60);
    _tick = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      setState(() => _cooldown--);
      if (_cooldown <= 0) t.cancel();
    });
  }

  /// A backup was found while this phone has data: ask once.
  Future<void> _maybeAskChoice() async {
    final c = _c;
    if (c == null || c.pendingChoice == null || _choiceOpen || !mounted) {
      return;
    }
    _choiceOpen = true;
    final l = context.l10n;
    final toaster = LumaToaster.of(context);
    final date = DateFormat.yMMMd().format(c.pendingChoice!.updatedAt);
    final useBackup = await g.showGlassSheet<bool>(
      context: context,
      builder: (s) => _ChoiceSheet(
        title: l.accChoiceTitle,
        body: l.accChoiceBody(date),
        primary: l.accUseBackup,
        secondary: l.accKeepPhone,
        hint: l.accKeepPhoneHint,
      ),
    );
    _choiceOpen = false;
    if (useBackup == true) {
      await c.restore(c.pendingChoice);
      toaster.show(l.accRestored);
    } else if (useBackup == false) {
      await c.keepThisPhone();
      toaster.show(l.accBackedUp);
    }
  }

  Future<bool> _confirm({
    required String title,
    required String body,
    required String action,
    bool destructive = false,
  }) async =>
      await g.showGlassSheet<bool>(
        context: context,
        builder: (s) => _ConfirmSheet(
          title: title,
          body: body,
          action: action,
          cancel: s.l10n.accCancel,
          destructive: destructive,
        ),
      ) ==
      true;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = _c;
    if (c == null || !c.service.available) {
      return SettingsPage(
        title: l.accTitle,
        children: [
          _Hero(),
          _Note(text: l.accErrUnavailable),
        ],
      );
    }
    return ListenableBuilder(
      listenable: c,
      builder: (context, _) => SettingsPage(
        title: l.accTitle,
        children: c.signedIn ? _signedIn(l, c) : _signedOut(l),
      ),
    );
  }

  List<Widget> _signedOut(AppLocalizations l) {
    final s = _service!;
    final social = s.appleAvailable || s.googleAvailable;
    return [
      _Hero(),
      if (s.appleAvailable)
        _ProviderButton(
          label: l.accApple,
          icon: PhosphorIconsFill.appleLogo,
          dark: true,
          onTap: () => _run(s.signInWithApple),
        ),
      if (s.googleAvailable)
        _ProviderButton(
          label: l.accGoogle,
          icon: PhosphorIconsBold.googleLogo,
          onTap: () => _run(s.signInWithGoogle),
        ),
      if (social)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(l.accOr, style: AppText.caption),
              ),
              const Expanded(child: Divider()),
            ],
          ),
        ),
      if (_sentTo == null) ...[
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(18, 4, 12, 4),
          decoration: lumaFrost(radius: 22),
          child: TextField(
            controller: _emailField,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.send,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _sendLink(),
            style: AppText.body.copyWith(color: AppColors.plum),
            decoration: InputDecoration(
              hintText: l.accEmailHint,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              icon: const Icon(
                PhosphorIconsRegular.envelopeSimple,
                color: settingsBodyColor,
              ),
            ),
          ),
        ),
        if (_fieldError != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, top: 6),
            child: Semantics(
              liveRegion: true,
              child: Text(
                _fieldError!,
                style: AppText.caption.copyWith(color: AppColors.error),
              ),
            ),
          ),
        const SizedBox(height: 12),
        LumaButton(
          label: l.accSendLink,
          arrow: false,
          loading: _busy,
          onPressed: _busy ? null : _sendLink,
        ),
      ] else
        Container(
          padding: const EdgeInsets.all(18),
          decoration: lumaFrost(radius: 22),
          child: Column(
            children: [
              const SettingsIllustration('settings_premium', size: 44),
              const SizedBox(height: 8),
              Text(
                l.accSentTitle,
                style: AppText.title.copyWith(color: settingsTitleColor),
              ),
              const SizedBox(height: 6),
              Text(
                l.accSentBody(_sentTo!),
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(color: settingsBodyColor),
              ),
              const SizedBox(height: 12),
              LumaButton.secondary(
                label: _cooldown > 0
                    ? '${l.accResend} (${_cooldown}s)'
                    : l.accResend,
                onPressed: _cooldown > 0 || _busy
                    ? null
                    : () => _run(() async {
                        await _service!.sendEmailLink(_sentTo!);
                        _startCooldown();
                      }),
              ),
              LumaButton.text(
                label: l.accUseOther,
                onPressed: () => setState(() => _sentTo = null),
              ),
            ],
          ),
        ),
    ];
  }

  List<Widget> _signedIn(AppLocalizations l, BackupController c) {
    final u = c.user!;
    final name =
        u.email ??
        switch (u.provider) {
          'apple' => 'Apple',
          'google' => 'Google',
          _ => '',
        };
    final f = DateFormat.MMMd().add_jm();
    final status = switch (c.status) {
      BackupStatus.saving => l.accSaving,
      BackupStatus.failed => l.accFailed,
      _ =>
        c.lastBackup == null ? l.accNever : l.accLast(f.format(c.lastBackup!)),
    };
    return [
      Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 18),
        decoration: lumaFrost(radius: 22),
        child: Row(
          children: [
            const SettingsIllustration('art_privacy', size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l.accSignedInAs(name),
                style: AppText.label.copyWith(color: settingsTitleColor),
              ),
            ),
          ],
        ),
      ),
      SettingsSection(
        title: l.accBackupTitle,
        children: [
          SettingsRow(
            icon: c.status == BackupStatus.failed
                ? PhosphorIconsRegular.cloudWarning
                : PhosphorIconsRegular.cloudCheck,
            title: status,
            destructive: c.status == BackupStatus.failed,
          ),
          SettingsRow(
            icon: PhosphorIconsRegular.arrowsClockwise,
            title: l.accAuto,
            subtitle: l.accAutoHint,
            trailing: g.GlassSwitch(
              value: c.auto,
              activeColor: settingsRose,
              semanticLabel: l.accAuto,
              onChanged: (v) => c.setAuto(v),
            ),
          ),
          SettingsRow(
            icon: PhosphorIconsRegular.cloudArrowUp,
            title: l.accBackUpNow,
            onTap: () => _run(c.backUpNow, done: l.accBackedUp),
          ),
          SettingsRow(
            icon: PhosphorIconsRegular.cloudArrowDown,
            title: l.accRestore,
            onTap: () async {
              if (await _confirm(
                title: l.accRestoreTitle,
                body: l.accRestoreBody,
                action: l.accRestoreConfirm,
              )) {
                await _run(c.restore, done: l.accRestored);
              }
            },
          ),
        ],
      ),
      SettingsSection(
        children: [
          SettingsRow(
            icon: PhosphorIconsRegular.signOut,
            title: l.accSignOut,
            subtitle: l.accSignOutHint,
            onTap: () => _run(c.signOut, done: l.accSignedOutToast),
          ),
          SettingsRow(
            icon: PhosphorIconsRegular.trash,
            title: l.accDelete,
            destructive: true,
            onTap: () async {
              if (await _confirm(
                title: l.accDeleteTitle,
                body: l.accDeleteBody,
                action: l.accDelete,
                destructive: true,
              )) {
                await _run(c.deleteAccount, done: l.accDeleted);
              }
            },
          ),
        ],
      ),
      _Note(text: l.accPrivacy),
    ];
  }
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, settingsRoseSoft],
        ),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Column(
        children: [
          const SettingsIllustration('art_privacy', size: 64),
          const SizedBox(height: 10),
          Text(
            l.accHeroTitle,
            textAlign: TextAlign.center,
            style: AppText.hero.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            l.accHeroBody,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(color: settingsBodyColor),
          ),
          const SizedBox(height: 8),
          Text(
            l.accPrivacy,
            textAlign: TextAlign.center,
            style: AppText.caption.copyWith(color: settingsBodyColor),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppText.caption.copyWith(color: settingsBodyColor),
    ),
  );
}

class _ProviderButton extends StatelessWidget {
  const _ProviderButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.dark = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool dark;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: LumaPressable(
        pressedScale: 0.97,
        onPressed: onTap,
        child: Container(
          height: 54,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: dark ? Colors.black : Colors.white,
            borderRadius: AppRadii.pillBorder,
            border: dark ? null : Border.all(color: const Color(0xFFE6D9DF)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: dark ? Colors.white : Colors.black),
              const SizedBox(width: 10),
              Text(
                label,
                style: AppText.label.copyWith(
                  color: dark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _ConfirmSheet extends StatelessWidget {
  const _ConfirmSheet({
    required this.title,
    required this.body,
    required this.action,
    required this.cancel,
    this.destructive = false,
  });

  final String title;
  final String body;
  final String action;
  final String cancel;
  final bool destructive;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppText.hero.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: AppText.body.copyWith(color: settingsBodyColor),
            ),
            const SizedBox(height: 18),
            Semantics(
              button: true,
              label: action,
              excludeSemantics: true,
              child: LumaPressable(
                pressedScale: 0.97,
                onPressed: () => Navigator.of(context).pop(true),
                child: Container(
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: destructive ? AppColors.error : AppColors.primary,
                    borderRadius: AppRadii.pillBorder,
                  ),
                  child: Text(
                    action,
                    style: AppText.label.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
            LumaButton.text(
              label: cancel,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ),
    ),
  );
}

class _ChoiceSheet extends StatelessWidget {
  const _ChoiceSheet({
    required this.title,
    required this.body,
    required this.primary,
    required this.secondary,
    required this.hint,
  });

  final String title;
  final String body;
  final String primary;
  final String secondary;
  final String hint;

  @override
  Widget build(BuildContext context) => Material(
    type: MaterialType.transparency,
    child: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 6, 22, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SettingsIllustration('art_privacy', size: 52),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppText.hero.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: AppText.body.copyWith(color: settingsBodyColor),
            ),
            const SizedBox(height: 18),
            LumaButton(
              label: primary,
              arrow: false,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 8),
            LumaButton.secondary(
              label: secondary,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            const SizedBox(height: 6),
            Text(
              hint,
              textAlign: TextAlign.center,
              style: AppText.caption.copyWith(color: settingsBodyColor),
            ),
          ],
        ),
      ),
    ),
  );
}
