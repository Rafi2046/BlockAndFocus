// Renders Kaku's notification large icons from the painter, so the PNGs
// always match the drawn crow and the palette. Run after changing either:
//
//   flutter test tool/render_kaku_icons_test.dart
//
// Writes android/app/src/main/res/drawable-nodpi/kaku_<pose>.png.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/theme/app_colors.dart';
import 'package:goal_app/core/widgets/kaku/kaku_painter.dart';
import 'package:material_ui/material_ui.dart';

const double _size = 256;
const List<KakuPose> _poses = [
  KakuPose.watching,
  KakuPose.shouting,
  KakuPose.sulking,
  KakuPose.asleep,
];

void main() {
  testWidgets('render Kaku large icons', (tester) async {
    const colors = AppColors.light;
    // On the signal disc the beak can't be yellow; the shade keeps it
    // apart from the head.
    final inks = KakuInks(
      body: colors.crow,
      shade: colors.crowShade,
      edge: colors.crowEdge,
      beak: colors.crowShade,
      eye: colors.surface,
      pupil: colors.onSignal,
      legs: colors.crowShade,
    );
    final out = Directory('android/app/src/main/res/drawable-nodpi')
      ..createSync(recursive: true);
    for (final pose in _poses) {
      final key = GlobalKey();
      await tester.pumpWidget(
        Center(
          child: RepaintBoundary(
            key: key,
            child: SizedBox.square(
              dimension: _size,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.signal,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(_size * 0.16),
                  child: CustomPaint(
                    painter: KakuPainter(pose: pose, inks: inks),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final bytes = await tester.runAsync(() async {
        final image = await boundary.toImage();
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        return data!.buffer.asUint8List();
      });
      File('${out.path}/kaku_${pose.name}.png').writeAsBytesSync(bytes!);
    }
  });
}
