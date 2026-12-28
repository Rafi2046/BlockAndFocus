import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/widgets/progress_ring.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

ProgressRingPainter _painter(WidgetTester tester) {
  final paint = tester.widget<CustomPaint>(
    find.descendant(
      of: find.byType(ProgressRing),
      matching: find.byType(CustomPaint),
    ),
  );
  return paint.painter! as ProgressRingPainter;
}

void main() {
  testWidgets('clamps values outside 0–1', (tester) async {
    await tester.pumpThemed(const ProgressRing(value: 1.7));
    expect(_painter(tester).progress, 1);

    await tester.pumpThemed(const ProgressRing(value: -0.5));
    await tester.pumpAndSettle();
    expect(_painter(tester).progress, 0);
  });

  testWidgets('announces the percentage in the current language', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpThemed(const ProgressRing(value: 0.25));
    expect(find.bySemanticsLabel('25% complete'), findsOneWidget);

    await tester.pumpThemed(
      const ProgressRing(value: 0.25),
      locale: const Locale('bn'),
    );
    expect(find.bySemanticsLabel(RegExp('সম্পন্ন')), findsOneWidget);
    handle.dispose();
  });

  testWidgets('animates between values', (tester) async {
    await tester.pumpThemed(const ProgressRing(value: 0));
    await tester.pumpThemed(const ProgressRing(value: 1));
    await tester.pump(const Duration(milliseconds: 100));
    final midway = _painter(tester).progress;
    expect(midway, greaterThan(0));
    expect(midway, lessThan(1));
    await tester.pumpAndSettle();
    expect(_painter(tester).progress, 1);
  });

  testWidgets('jumps straight to the value when reduce motion is on', (
    tester,
  ) async {
    await tester.pumpThemed(
      const ProgressRing(value: 0),
      disableAnimations: true,
    );
    await tester.pumpThemed(
      const ProgressRing(value: 0.8),
      disableAnimations: true,
    );
    await tester.pump();
    expect(_painter(tester).progress, closeTo(0.8, 1e-9));
  });

  testWidgets('shows its child in the middle', (tester) async {
    await tester.pumpThemed(
      const ProgressRing(value: 0.5, child: Text('12:00')),
    );
    expect(find.text('12:00'), findsOneWidget);
  });
}
