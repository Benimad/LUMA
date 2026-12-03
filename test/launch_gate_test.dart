import 'package:cycle_app/core/design_system/design_system.dart';
import 'package:cycle_app/features/splash/presentation/launch_gate.dart';
import 'package:cycle_app/features/splash/presentation/splash_bloom.dart';
import 'package:flutter/cupertino.dart' show CupertinoActivityIndicator;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(String text) => MaterialApp(home: Scaffold(body: Text(text)));

void main() {
  testWidgets('plays the bloom, then reveals the app underneath', (
    tester,
  ) async {
    await tester.pumpWidget(
      LaunchGate<String>(startup: () async => 'ready', onReady: _app),
    );

    // First frame: launch layer only, app not built yet.
    expect(find.byType(SplashBloom), findsOneWidget);
    expect(find.bySemanticsLabel('Petaly is opening'), findsOneWidget);

    await tester.pump(); // startup resolves, app mounts underneath
    expect(find.text('ready'), findsOneWidget);
    expect(find.byType(SplashBloom), findsOneWidget); // still covered

    await tester.pump(SplashBloom.duration);
    await tester.pumpAndSettle();

    expect(find.byType(SplashBloom), findsNothing);
    expect(find.text('ready'), findsOneWidget);
    expect(find.text('Petaly'), findsNothing);
  });

  testWidgets('startup error shows plain words and Try again recovers', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      LaunchGate<String>(
        startup: () async {
          calls++;
          if (calls == 1) throw StateError('prefs unreadable');
          return 'recovered';
        },
        onReady: _app,
      ),
    );
    // The error is reported to FlutterError; swallow it for the test.
    await tester.pump();
    tester.takeException();
    await tester.pump(SplashBloom.duration);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't open Petaly"), findsOneWidget);
    expect(
      find.textContaining('Your entries are still saved on this phone'),
      findsOneWidget,
    );
    expect(find.text('recovered'), findsNothing);

    await tester.tap(find.text('Try again'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(calls, 2);
    expect(find.text("Couldn't open Petaly"), findsNothing);
    expect(find.text('recovered'), findsOneWidget);
  });

  testWidgets('reduce motion skips the animation', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: LaunchGate<String>(startup: () async => 'ready', onReady: _app),
      ),
    );
    await tester.pump(); // startup + post-frame completion
    // Only the settle time (300ms) and the fade (450ms) remain.
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.byType(SplashBloom), findsNothing);
    expect(find.text('ready'), findsOneWidget);
  });

  group('LumaButton', () {
    Widget host(Widget child) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: SizedBox(width: 300, child: child)),
    );

    testWidgets('taps, keeps the 58 height, and ignores taps when disabled', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        host(LumaButton(label: 'Save', onPressed: () => taps++)),
      );
      expect(tester.getSize(find.byType(LumaButton)).height, LumaButton.height);
      await tester.tap(find.text('Save'));
      expect(taps, 1);

      await tester.pumpWidget(
        host(const LumaButton(label: 'Save', onPressed: null)),
      );
      await tester.tap(find.text('Save'), warnIfMissed: false);
      expect(taps, 1);
    });

    testWidgets('loading shows a spinner, keeps width, ignores taps', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        host(LumaButton(label: 'Save', expand: false, onPressed: () => taps++)),
      );
      final width = tester.getSize(find.byType(LumaButton)).width;

      await tester.pumpWidget(
        host(
          LumaButton(
            label: 'Save',
            expand: false,
            loading: true,
            onPressed: () => taps++,
          ),
        ),
      );
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
      expect(tester.getSize(find.byType(LumaButton)).width, width);
      await tester.tap(find.byType(LumaButton), warnIfMissed: false);
      expect(taps, 0);
    });
  });
}
