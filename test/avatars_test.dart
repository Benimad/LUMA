import 'dart:io';

import 'package:cycle_app/application/app_state.dart';
import 'package:cycle_app/data/repositories/preferences_app_repository.dart';
import 'package:cycle_app/features/settings/presentation/settings_kit.dart';
import 'package:cycle_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('a portrait avatar shows on Today and in Settings', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'avatar': 'avatar_3',
    });
    final s = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(CycleApp(state: s));
    await tester.pumpAndSettle();
    // Regression: Today used to look the portrait up as an emoji asset.
    final portrait = find.byWidgetPredicate(
      (w) =>
          w is Image &&
          w.image is AssetImage &&
          (w.image as AssetImage).assetName ==
              'assets/illustrations/avatars/avatar_3.webp',
    );
    expect(portrait, findsOneWidget);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(portrait, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('every portrait key has its file', () {
    for (final key in profileAvatars.where((k) => k.startsWith('avatar_'))) {
      expect(
        File('assets/illustrations/avatars/$key.webp').existsSync(),
        isTrue,
        reason: key,
      );
    }
  });

  testWidgets('a legacy flower choice stays visible on Today and in Settings', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'avatar': 'hibiscus',
    });
    final state = await AppState.load(await PreferencesAppRepository.create());
    await tester.pumpWidget(CycleApp(state: state));
    await tester.pumpAndSettle();
    final illustration = find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName ==
              'assets/illustrations/avatars/flower_hibiscus.webp',
    );
    expect(illustration, findsOneWidget);
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(illustration, findsOneWidget);
    expect(state.avatar, 'hibiscus');
    expect(tester.takeException(), isNull);
  });

  test('all profile choices resolve to existing illustrations', () {
    for (final key in profileAvatars) {
      final asset = profileAvatarAsset(key);
      expect(asset, isNotNull, reason: key);
      expect(File(asset!).existsSync(), isTrue, reason: key);
    }
  });
}
