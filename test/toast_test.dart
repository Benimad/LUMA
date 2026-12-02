import 'package:cycle_app/core/design_system/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<BuildContext> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    late BuildContext ctx;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) {
            ctx = c;
            return const Scaffold(body: SizedBox.expand());
          },
        ),
      ),
    );
    return ctx;
  }

  testWidgets('shows at the top, one at a time, then leaves', (tester) async {
    final ctx = await pump(tester);
    showLumaToast(ctx, 'Saved');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Saved'), findsOneWidget);
    // Under the status bar, at the top of the screen.
    final y = tester.getTopLeft(find.text('Saved')).dy;
    expect(y, greaterThan(8));
    expect(y, lessThan(100));

    showLumaToast(ctx, 'Could not save', kind: ToastKind.error);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Saved'), findsNothing);
    expect(find.text('Could not save'), findsOneWidget);

    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Could not save'), findsNothing);
  });

  testWidgets('a tap closes it', (tester) async {
    final ctx = await pump(tester);
    showLumaToast(ctx, 'Hello', kind: ToastKind.info);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Hello'));
    await tester.pumpAndSettle();
    expect(find.text('Hello'), findsNothing);
  });
}
