import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/application/backup_controller.dart';
import 'package:cycle_app/data/account/account_service.dart';
import 'package:cycle_app/data/backup/snapshot.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/domain/entities/day_log.dart';
import 'package:cycle_app/domain/services/cycle_engine.dart';
import 'package:cycle_app/features/account/presentation/account_screen.dart';
import 'package:cycle_app/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:g1455/g1455.dart' as g;
import 'package:shared_preferences/shared_preferences.dart';

/// In-memory account: one user, one backup row.
class FakeAccount implements AccountService {
  final _changes = StreamController<AccountUser?>.broadcast();
  AccountUser? user;
  RemoteBackup? backup;
  int uploads = 0;
  String? linkSentTo;
  bool deleted = false;

  void signIn() {
    user = const AccountUser(id: 'u1', email: 'sara@example.com');
    _changes.add(user);
  }

  @override
  bool get available => true;
  @override
  bool get appleAvailable => false;
  @override
  bool get googleAvailable => false;
  @override
  bool get emailAvailable => true;
  @override
  AccountUser? get current => user;
  @override
  Stream<AccountUser?> get changes => _changes.stream;
  @override
  Future<void> sendEmailLink(String email) async => linkSentTo = email;
  @override
  Future<void> signInWithApple() async {}
  @override
  Future<void> signInWithGoogle() async {}
  @override
  Future<void> signOut() async => user = null;
  @override
  Future<void> deleteAccount() async {
    deleted = true;
    user = null;
    backup = null;
  }

  @override
  Future<RemoteBackup?> fetchBackup() async => backup;
  @override
  Future<DateTime> uploadBackup(
    Map<String, Object?> data, {
    required int format,
  }) async {
    uploads++;
    final now = DateTime(2026, 12, 3, 10, 42);
    // Through JSON, like the real table.
    backup = RemoteBackup(
      data: jsonDecode(jsonEncode(data)) as Map<String, Object?>,
      updatedAt: now,
    );
    return now;
  }
}

final today = dateOnly(DateTime.now());

Map<String, Object> phoneData() => {
  'onboarded': true,
  'displayName': 'Sara',
  'goal': 'Track my cycle',
  'cycleLength': 30,
  'starts': [dateKey(addDays(today, -40)), dateKey(addDays(today, -10))],
  'logs': jsonEncode({
    dateKey(today): DayLog(symptoms: {'Cramps'}, note: 'hi').toJson(),
  }),
};

Future<(AppState, SharedPreferences)> load(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  final p = await SharedPreferences.getInstance();
  return (await AppState.load(PreferencesAppRepository(p)), p);
}

void main() {
  test('every saved key is backed up (except the device-only ones)', () {
    final source = File('lib/data/repositories/preferences_app_repository.dart')
        .readAsStringSync();
    final keys = RegExp(
      r"_preferences\s*\.\s*(?:set|get|remove)\w*\(\s*'(\w+)'",
    ).allMatches(source).map((m) => m.group(1)!).toSet();
    const deviceOnly = {'askCount', 'askDay'};
    expect(keys.difference(backupKeys.toSet()), deviceOnly);
  });

  test('snapshot → restore on another phone gives the same data', () async {
    final (_, p) = await load(phoneData());
    final snap =
        jsonDecode(jsonEncode(takeSnapshot(p))) as Map<String, Object?>;
    expect(snapshotHasData(snap), isTrue);

    final (_, p2) = await load({'locale': 'fr'});
    await restoreSnapshot(p2, snap);
    final restored = await AppState.load(PreferencesAppRepository(p2));
    expect(restored.displayName, 'Sara');
    expect(restored.cycleLength, 30);
    expect(restored.periodStarts, hasLength(2));
    expect(restored.logFor(today)!.note, 'hi');
    expect(p2.containsKey('locale'), isFalse); // the backup had none
  });

  group('after sign-in', () {
    test('no backup yet: this phone is backed up', () async {
      final (s, p) = await load(phoneData());
      final fake = FakeAccount();
      final c = BackupController(s, fake, p);
      fake.signIn();
      await pumpEventQueue();
      expect(fake.uploads, 1);
      expect(c.lastBackup, isNotNull);
      expect(c.status, BackupStatus.saved);
    });

    test('a new, empty phone gets the backup', () async {
      final (_, old) = await load(phoneData());
      final fake = FakeAccount()
        ..backup = RemoteBackup(
          data:
              jsonDecode(jsonEncode(takeSnapshot(old))) as Map<String, Object?>,
          updatedAt: DateTime(2026, 12, 1),
        );
      final (s, p) = await load({});
      BackupController(s, fake, p);
      fake.signIn();
      await pumpEventQueue();
      expect(s.displayName, 'Sara');
      expect(s.logFor(today)!.symptoms, {'Cramps'});
      expect(fake.uploads, 0);
    });

    test('both have data: ask, then keep this phone', () async {
      final fake = FakeAccount()
        ..backup = RemoteBackup(
          data: {
            'onboarded': {'t': 'bool', 'v': true},
          },
          updatedAt: DateTime(2026, 11, 1),
        );
      final (s, p) = await load(phoneData());
      final c = BackupController(s, fake, p);
      fake.signIn();
      await pumpEventQueue();
      expect(c.pendingChoice, isNotNull);
      expect(fake.uploads, 0);
      await c.keepThisPhone();
      expect(c.pendingChoice, isNull);
      expect(fake.uploads, 1);
    });
  });

  test('changes are backed up automatically once signed in', () async {
    final (s, p) = await load(phoneData());
    final fake = FakeAccount();
    final c = BackupController(
      s,
      fake,
      p,
      delay: const Duration(milliseconds: 10),
    );
    fake.signIn();
    await pumpEventQueue();
    final before = fake.uploads;
    await s.setDisplayName('Sara B');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(fake.uploads, before + 1);
    await c.setAuto(false);
    final after = fake.uploads;
    await s.setDisplayName('Sara C');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(fake.uploads, after);
  });

  group('screen', () {
    Future<(FakeAccount, BackupController)> pump(
      WidgetTester tester, {
      bool signedIn = false,
    }) async {
      tester.view.physicalSize = const Size(430, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (s, p) = await load(phoneData());
      final fake = FakeAccount();
      if (signedIn) {
        fake.user = const AccountUser(id: 'u1', email: 'sara@example.com');
      }
      final c = BackupController(s, fake, p);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => g.GlassHost(child: child!),
          home: AccountScreen(controller: c),
        ),
      );
      await tester.pumpAndSettle();
      return (fake, c);
    }

    testWidgets('signed out: checks the email, then sends the link', (
      tester,
    ) async {
      final (fake, _) = await pump(tester);
      expect(find.text('Keep your data safe'), findsOneWidget);
      expect(find.text('Continue with Apple'), findsNothing); // not configured
      await tester.enterText(find.byType(TextField), 'nope');
      // A focused field never settles under GlassHost (LESSONS.md).
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.tap(find.text('Email me a sign-in link'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'sara@example.com');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      await tester.tap(find.text('Email me a sign-in link'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(fake.linkSentTo, 'sara@example.com');
      expect(find.text('Check your email'), findsOneWidget);
      await tester.pump(const Duration(seconds: 61)); // resend cooldown
    });

    testWidgets('signed in: delete asks first, then deletes', (tester) async {
      final (fake, c) = await pump(tester, signedIn: true);
      expect(find.text('Signed in as sara@example.com'), findsOneWidget);
      expect(find.text('Not backed up yet'), findsOneWidget);
      final delete = find.text('Delete account');
      await tester.scrollUntilVisible(delete, 200);
      await tester.tap(delete);
      await tester.pumpAndSettle();
      expect(find.text('Delete your account?'), findsOneWidget);
      await tester.tap(find.text('Delete account').last);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(fake.deleted, isTrue);
      expect(c.signedIn, isFalse);
      await tester.pump(const Duration(seconds: 7)); // toast leaves
      await tester.pumpAndSettle();
    });
  });
}
