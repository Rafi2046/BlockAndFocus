import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/widgets/kaku/kaku.dart';
import 'package:goal_app/core/widgets/kaku/kaku_says.dart';
import 'package:goal_app/core/widgets/kaku/kaku_wire.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('every pose paints in ${mode.name} mode', (tester) async {
      for (final pose in KakuPose.values) {
        await tester.pumpThemed(Kaku(pose: pose), themeMode: mode);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('bobs once on appear, then settles', (tester) async {
    await tester.pumpThemed(const Kaku());
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pump(const Duration(seconds: 1));
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('pecks when tapped, and stops', (tester) async {
    await tester.pumpThemed(const Kaku());
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Kaku));
    await tester.pump();
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
  });

  testWidgets('holds still with reduce motion on', (tester) async {
    await tester.pumpThemed(const Kaku(), disableAnimations: true);
    expect(tester.hasRunningAnimations, isFalse);
    await tester.tap(find.byType(Kaku));
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('a new pose plays the bob again', (tester) async {
    await tester.pumpThemed(const Kaku());
    await tester.pumpAndSettle();
    await tester.pumpThemed(const Kaku(pose: KakuPose.proud));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
  });

  testWidgets('Kaku is hidden from screen readers; its line is not', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpThemed(
      const SizedBox(width: 320, child: KakuSays(line: 'কা?')),
    );
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('কা?'), findsOneWidget);
    final kaku = tester.getSemantics(find.byType(Kaku));
    expect(kaku.label, isEmpty);
    handle.dispose();
  });

  testWidgets('the wire clamps progress and walks Kaku to the far end', (
    tester,
  ) async {
    Future<double> kakuLeft(double value) async {
      await tester.pumpThemed(
        SizedBox(width: 300, child: KakuWire(value: value, kakuSize: 60)),
      );
      await tester.pumpAndSettle();
      final wire = tester.getTopLeft(find.byType(KakuWire)).dx;
      return tester.getTopLeft(find.byType(Kaku)).dx - wire;
    }

    expect(await kakuLeft(-1), 0);
    expect(await kakuLeft(0.5), 120);
    expect(await kakuLeft(1), 240);
    expect(await kakuLeft(3), 240);
  });

  testWidgets('a long Bangla line at 200% text does not overflow', (
    tester,
  ) async {
    await tester.pumpThemed(
      const SizedBox(
        width: 320,
        child: KakuSays(line: 'এখনও শুরুই করোনি? আমি কিন্তু বসে আছি।'),
      ),
      textScale: 2,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
