import 'package:material_ui/material_ui.dart';

import 'kaku_inks.dart';

export 'kaku_inks.dart';

/// Draws Kaku, an original geometric crow facing left, in a 120 x 112 box
/// scaled to the canvas. Flat shapes only: no image assets.
class KakuPainter extends CustomPainter {
  const KakuPainter({required this.pose, required this.inks});

  final KakuPose pose;
  final KakuInks inks;

  static const Size box = Size(120, 112);

  /// Where the feet end (legs reach y = 106 with a 3-unit stroke). Below it
  /// the box is empty, so layouts end Kaku here to make it stand.
  static const double feetY = 107.5;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / box.width, size.height / box.height);
    if (pose == KakuPose.sulking) {
      // Turned away: the same crow, mirrored.
      canvas.translate(box.width, 0);
      canvas.scale(-1, 1);
    }
    final fill = Paint()..color = inks.body;
    final shade = Paint()..color = inks.shade;
    final edge = Paint()
      ..color = inks.edge
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final asleep = pose == KakuPose.asleep;
    final proud = pose == KakuPose.proud;
    // Head position and body drop vary by pose.
    final head = switch (pose) {
      KakuPose.watching => const Offset(44, 42),
      KakuPose.shouting => const Offset(44, 36),
      KakuPose.proud => const Offset(46, 32),
      KakuPose.asleep => const Offset(48, 56),
      KakuPose.sulking => const Offset(46, 46),
    };
    final drop = asleep ? 6.0 : 0.0;

    final tail = Path()
      ..moveTo(86, 66 + drop)
      ..lineTo(118, proud ? 80 : 86 + drop)
      ..lineTo(112, proud ? 90 : 96 + drop)
      ..lineTo(80, 80 + drop)
      ..close();
    _shape(canvas, tail, shade, edge);

    final body = Path()
      ..moveTo(40, 56 + drop)
      ..cubicTo(40, 38 + drop, 60, 32 + drop, 76, 40 + drop)
      ..cubicTo(94, 48 + drop, 96, 72 + drop, 86, 84 + drop)
      ..cubicTo(76, 96 + drop, 52, 96 + drop, 44, 84 + drop)
      ..cubicTo(40, 76 + drop, 40, 66 + drop, 40, 56 + drop)
      ..close();
    _shape(canvas, body, fill, edge);

    if (!asleep) {
      canvas.drawPath(
        Path()
          ..moveTo(56, 58)
          ..quadraticBezierTo(74, 60, 86, 78),
        Paint()
          ..color = inks.shade
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4,
      );
    }
    final legs = Paint()
      ..color = inks.legs
      ..strokeWidth = 3;
    canvas.drawLine(Offset(58, 92 + drop / 2), const Offset(56, 106), legs);
    canvas.drawLine(Offset(68, 92 + drop / 2), const Offset(70, 106), legs);

    canvas.drawCircle(head, 18, fill);
    if (inks.edge.a > 0) canvas.drawCircle(head, 18, edge);
    _beak(canvas, head);
    _eye(canvas, head);
    canvas.restore();
  }

  void _shape(Canvas canvas, Path path, Paint fill, Paint edge) {
    canvas.drawPath(path, fill);
    if (inks.edge.a > 0) canvas.drawPath(path, edge);
  }

  void _beak(Canvas canvas, Offset h) {
    final beak = Paint()..color = inks.beak;
    final x = h.dx - 16;
    Path tri(List<Offset> p) => Path()..addPolygon(p, true);
    switch (pose) {
      case KakuPose.shouting:
        canvas.drawPath(
          tri([
            Offset(x, h.dy - 6),
            Offset(x - 26, h.dy - 10),
            Offset(x, h.dy + 2),
          ]),
          beak,
        );
        canvas.drawPath(
          tri([
            Offset(x, h.dy + 6),
            Offset(x - 22, h.dy + 16),
            Offset(x, h.dy + 10),
          ]),
          beak,
        );
      case KakuPose.proud:
        canvas.drawPath(
          tri([
            Offset(x, h.dy - 6),
            Offset(x - 24, h.dy - 6),
            Offset(x, h.dy + 6),
          ]),
          beak,
        );
      case KakuPose.watching || KakuPose.asleep || KakuPose.sulking:
        final tip = pose == KakuPose.asleep ? 10.0 : 4.0;
        canvas.drawPath(
          tri([
            Offset(x, h.dy - 4),
            Offset(x - 22, h.dy + tip),
            Offset(x, h.dy + 9),
          ]),
          beak,
        );
    }
  }

  void _eye(Canvas canvas, Offset h) {
    final eye = Offset(h.dx - 4, h.dy - 4);
    if (pose == KakuPose.asleep) {
      canvas.drawPath(
        Path()
          ..moveTo(eye.dx - 6, eye.dy)
          ..quadraticBezierTo(eye.dx - 1, eye.dy + 4, eye.dx + 4, eye.dy),
        Paint()
          ..color = inks.eye
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      return;
    }
    canvas.drawCircle(eye, 5.5, Paint()..color = inks.eye);
    canvas.drawCircle(
      eye.translate(-1.5, 0.5),
      2.6,
      Paint()..color = inks.pupil,
    );
    if (pose == KakuPose.sulking) {
      // A heavy lid over the top half, and a flat brow.
      canvas.drawRect(
        Rect.fromLTRB(eye.dx - 6, eye.dy - 6, eye.dx + 6, eye.dy),
        Paint()..color = inks.body,
      );
      canvas.drawLine(
        Offset(eye.dx - 7, eye.dy),
        Offset(eye.dx + 7, eye.dy),
        Paint()
          ..color = inks.beak
          ..strokeWidth = 2.5,
      );
      return;
    }
    // The brow: raised when proud, low and cross when shouting.
    final tilt = pose == KakuPose.shouting
        ? 5.0
        : (pose == KakuPose.proud ? -2 : 3);
    canvas.drawLine(
      Offset(eye.dx - 7, eye.dy - 8),
      Offset(eye.dx + 7, eye.dy - 8 + tilt),
      Paint()
        ..color = inks.beak
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(KakuPainter old) => old.pose != pose || old.inks != inks;
}
