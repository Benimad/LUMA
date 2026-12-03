import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/account/account_service.dart';
import 'package:cycle_app/data/backup/snapshot.dart';

enum BackupStatus { idle, saving, saved, failed }

/// Keeps the account's backup in step with the phone (DESIGN.md 32):
/// a backup a few seconds after each change while signed in, a restore on
/// a new (empty) phone, and a choice when both the phone and the account
/// hold data.
class BackupController extends ChangeNotifier {
  BackupController(
    this.state,
    this.service,
    this._prefs, {
    this.delay = const Duration(seconds: 4),
  }) {
    user = service.current;
    lastBackup = DateTime.tryParse(_prefs.getString(_lastKey) ?? '');
    auto = _prefs.getBool(_autoKey) ?? true;
    _auth = service.changes.listen(_onAuth);
    state.addListener(_changed);
  }

  static const _lastKey = 'lastBackupAt';
  static const _autoKey = 'autoBackup';

  /// Quiet time after a change before the automatic backup.
  final Duration delay;

  final AppState state;
  final AccountService service;
  final SharedPreferences _prefs;
  StreamSubscription<AccountUser?>? _auth;
  Timer? _debounce;
  bool _restoring = false;

  AccountUser? user;
  DateTime? lastBackup;
  bool auto = true;
  BackupStatus status = BackupStatus.idle;

  /// A backup found at sign-in while this phone also has data: the UI asks
  /// which one to keep.
  RemoteBackup? pendingChoice;

  static BackupController? instance;

  bool get signedIn => user != null;

  Future<void> _onAuth(AccountUser? next) async {
    final was = user?.id;
    user = next;
    notifyListeners();
    if (next != null && next.id != was) await afterSignIn();
  }

  /// First sync after signing in.
  Future<void> afterSignIn() async {
    try {
      final remote = await service.fetchBackup();
      if (remote == null || !snapshotHasData(remote.data)) {
        await backUpNow();
      } else if (!state.hasUserData) {
        await restore(remote);
      } else {
        pendingChoice = remote;
        notifyListeners();
      }
    } on AccountException {
      status = BackupStatus.failed;
      notifyListeners();
    }
  }

  void _changed() {
    if (!signedIn || !auto || _restoring || pendingChoice != null) return;
    _debounce?.cancel();
    _debounce = Timer(delay, () => backUpNow());
  }

  Future<void> backUpNow() async {
    if (!signedIn) return;
    _debounce?.cancel();
    status = BackupStatus.saving;
    notifyListeners();
    try {
      lastBackup = await service.uploadBackup(
        takeSnapshot(_prefs),
        format: snapshotFormat,
      );
      await _prefs.setString(_lastKey, lastBackup!.toIso8601String());
      status = BackupStatus.saved;
    } on AccountException {
      status = BackupStatus.failed;
    }
    notifyListeners();
  }

  /// Replaces this phone's data with [backup] (or the latest one).
  Future<void> restore([RemoteBackup? backup]) async {
    _restoring = true;
    try {
      final b = backup ?? await service.fetchBackup();
      if (b == null) return;
      await restoreSnapshot(_prefs, b.data);
      await state.reload();
      lastBackup = b.updatedAt;
      await _prefs.setString(_lastKey, b.updatedAt.toIso8601String());
      pendingChoice = null;
      status = BackupStatus.saved;
    } on AccountException {
      status = BackupStatus.failed;
    } finally {
      _restoring = false;
      notifyListeners();
    }
  }

  /// Keeps this phone's data and overwrites the account's backup with it.
  Future<void> keepThisPhone() async {
    pendingChoice = null;
    await backUpNow();
  }

  Future<void> setAuto(bool value) async {
    auto = value;
    await _prefs.setBool(_autoKey, value);
    notifyListeners();
    if (value) await backUpNow();
  }

  Future<void> signOut() async {
    await service.signOut();
    _clear();
  }

  Future<void> deleteAccount() async {
    await service.deleteAccount();
    _clear();
  }

  void _clear() {
    _debounce?.cancel();
    user = null;
    pendingChoice = null;
    lastBackup = null;
    status = BackupStatus.idle;
    _prefs.remove(_lastKey);
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _auth?.cancel();
    state.removeListener(_changed);
    super.dispose();
  }
}
