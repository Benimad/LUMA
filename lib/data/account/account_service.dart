import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:cycle_app/core/config/env.dart';

/// The deep link the sign-in email opens (allowed in Supabase Auth).
const authRedirect = 'petaly://auth-callback';

enum AccountError { unavailable, cancelled, offline, failed }

class AccountException implements Exception {
  const AccountException(this.error);

  final AccountError error;

  @override
  String toString() => 'AccountException($error)';
}

/// The signed-in account (no profile data: Petaly keeps that on the phone).
class AccountUser {
  const AccountUser({required this.id, this.email, this.provider});

  final String id;
  final String? email;

  /// 'email', 'apple' or 'google'.
  final String? provider;
}

/// The saved copy in the account.
class RemoteBackup {
  const RemoteBackup({required this.data, required this.updatedAt});

  final Map<String, Object?> data;
  final DateTime updatedAt;
}

/// Accounts and backups (DESIGN.md 32). Optional: Petaly works without one.
abstract class AccountService {
  /// False without Supabase (tests, offline builds).
  bool get available;
  bool get appleAvailable;
  bool get googleAvailable;

  /// Email link sign-in: hidden until a custom SMTP sender is set up
  /// (Supabase's built-in sender only mails the project team).
  bool get emailAvailable;

  AccountUser? get current;

  /// Fires when someone signs in or out (also after the email link).
  Stream<AccountUser?> get changes;

  Future<void> sendEmailLink(String email);
  Future<void> signInWithApple();
  Future<void> signInWithGoogle();
  Future<void> signOut();

  /// Deletes the account and its backup; the phone keeps its data.
  Future<void> deleteAccount();

  Future<RemoteBackup?> fetchBackup();
  Future<DateTime> uploadBackup(
    Map<String, Object?> data, {
    required int format,
  });

  static AccountService instance = const UnavailableAccountService();
}

class UnavailableAccountService implements AccountService {
  const UnavailableAccountService();

  Never _no() => throw const AccountException(AccountError.unavailable);

  @override
  bool get available => false;
  @override
  bool get appleAvailable => false;
  @override
  bool get googleAvailable => false;
  @override
  bool get emailAvailable => false;
  @override
  AccountUser? get current => null;
  @override
  Stream<AccountUser?> get changes => const Stream.empty();
  @override
  Future<void> sendEmailLink(String email) async => _no();
  @override
  Future<void> signInWithApple() async => _no();
  @override
  Future<void> signInWithGoogle() async => _no();
  @override
  Future<void> signOut() async {}
  @override
  Future<void> deleteAccount() async => _no();
  @override
  Future<RemoteBackup?> fetchBackup() async => null;
  @override
  Future<DateTime> uploadBackup(
    Map<String, Object?> data, {
    required int format,
  }) async => _no();
}

class SupabaseAccountService implements AccountService {
  SupabaseAccountService();

  SupabaseClient get _db => Supabase.instance.client;

  AccountUser? _user(User? u) => u == null
      ? null
      : AccountUser(
          id: u.id,
          email: u.email,
          provider: u.appMetadata['provider'] as String?,
        );

  @override
  bool get available => true;

  @override
  bool get appleAvailable =>
      Env.appleSignIn &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  @override
  /// On iPhone, Google is offered only next to Sign in with Apple (App Review
  /// 4.8): no Apple, no Google.
  bool get googleAvailable =>
      Env.hasGoogle &&
      (defaultTargetPlatform != TargetPlatform.iOS || appleAvailable);

  @override
  bool get emailAvailable => Env.emailSignIn;

  @override
  AccountUser? get current => _user(_db.auth.currentUser);

  @override
  Stream<AccountUser?> get changes =>
      _db.auth.onAuthStateChange.map((e) => _user(e.session?.user));

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AccountException {
      rethrow;
    } on SignInWithAppleAuthorizationException catch (e) {
      throw AccountException(
        e.code == AuthorizationErrorCode.canceled
            ? AccountError.cancelled
            : AccountError.failed,
      );
    } on GoogleSignInException catch (e) {
      throw AccountException(
        e.code == GoogleSignInExceptionCode.canceled
            ? AccountError.cancelled
            : AccountError.failed,
      );
    } on AuthException catch (_) {
      throw const AccountException(AccountError.failed);
    } on PostgrestException catch (_) {
      throw const AccountException(AccountError.failed);
    } catch (_) {
      throw const AccountException(AccountError.offline);
    }
  }

  @override
  Future<void> sendEmailLink(String email) => _guard(
    () => _db.auth.signInWithOtp(
      email: email.trim(),
      emailRedirectTo: authRedirect,
    ),
  );

  /// Native Sign in with Apple; Supabase checks the token and the nonce.
  @override
  Future<void> signInWithApple() => _guard(() async {
    final raw = _nonce();
    final cred = await SignInWithApple.getAppleIDCredential(
      scopes: [AppleIDAuthorizationScopes.email],
      nonce: sha256.convert(utf8.encode(raw)).toString(),
    );
    final token = cred.identityToken;
    if (token == null) throw const AccountException(AccountError.failed);
    await _db.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: token,
      nonce: raw,
    );
  });

  bool _googleReady = false;

  @override
  Future<void> signInWithGoogle() => _guard(() async {
    final google = GoogleSignIn.instance;
    if (!_googleReady) {
      await google.initialize(
        clientId: Env.googleIosClientId.isEmpty ? null : Env.googleIosClientId,
        serverClientId: Env.googleWebClientId,
      );
      _googleReady = true;
    }
    final account = await google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw const AccountException(AccountError.failed);
    const scopes = ['email'];
    final auth =
        await account.authorizationClient.authorizationForScopes(scopes) ??
        await account.authorizationClient.authorizeScopes(scopes);
    await _db.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: auth.accessToken,
    );
  });

  @override
  Future<void> signOut() => _guard(() => _db.auth.signOut());

  @override
  Future<void> deleteAccount() => _guard(() async {
    await _revokeApple();
    await _db.rpc<void>('delete_my_account');
    // The account is gone; drop the local session too.
    await _db.auth.signOut(scope: SignOutScope.local);
  });

  /// Apple accounts: revoke the Sign in with Apple tokens before deleting
  /// (App Review 5.1.1(v)). She confirms with Apple once more, which gives a
  /// fresh code; the apple-revoke function trades it and revokes it.
  /// Cancelling stops the deletion. A server problem does not: her account
  /// and backup are still deleted.
  Future<void> _revokeApple() async {
    final user = _db.auth.currentUser;
    final apple =
        user?.appMetadata['provider'] == 'apple' ||
        (user?.identities ?? const []).any((i) => i.provider == 'apple');
    if (!apple) return;
    final cred = await SignInWithApple.getAppleIDCredential(scopes: const []);
    try {
      await _db.functions.invoke(
        'apple-revoke',
        body: {'code': cred.authorizationCode},
      );
    } catch (_) {
      // Logged by the function; deletion goes on.
    }
  }

  @override
  Future<RemoteBackup?> fetchBackup() => _guard(() async {
    final uid = _db.auth.currentUser?.id;
    if (uid == null) return null;
    final row = await _db
        .from('backups')
        .select('data, updated_at')
        .eq('user_id', uid)
        .maybeSingle();
    if (row == null) return null;
    return RemoteBackup(
      data: Map<String, Object?>.from(row['data'] as Map),
      updatedAt: DateTime.parse(row['updated_at'] as String).toLocal(),
    );
  });

  @override
  Future<DateTime> uploadBackup(
    Map<String, Object?> data, {
    required int format,
  }) => _guard(() async {
    final uid = _db.auth.currentUser?.id;
    if (uid == null) throw const AccountException(AccountError.failed);
    final row = await _db
        .from('backups')
        .upsert({
          'user_id': uid,
          'data': data,
          'format': format,
          'app_version': '1.0.0',
        })
        .select('updated_at')
        .single();
    return DateTime.parse(row['updated_at'] as String).toLocal();
  });

  static String _nonce([int length = 32]) {
    const chars =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final r = Random.secure();
    return List.generate(length, (_) => chars[r.nextInt(chars.length)]).join();
  }
}
