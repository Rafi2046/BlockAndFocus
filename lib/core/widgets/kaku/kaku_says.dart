import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import 'kaku.dart';

/// Kaku with a speech bubble on its left. The bubble is real text (and a
/// live region, so a changed line is announced); Kaku itself is decorative.
///
/// Lays out as a row: bubble, then Kaku. The bubble's tail points at Kaku.
class KakuSays extends StatelessWidget {
  const KakuSays({
    super.key,
    required this.line,
    this.pose = KakuPose.watching,
    this.size = 88,
    this.ledge = false,
  });

  final String line;
  final KakuPose pose;
  final double size;

  /// Stand Kaku on a ledge; leave false when it sits on what follows.
  final bool ledge;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: size * 0.3),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: SpeechBubble(text: line),
            ),
          ),
        ),
        SizedBox(width: spacing.xs),
        Kaku(pose: pose, size: size, ledge: ledge),
      ],
    );
  }
}

/// An inverted (soot on concrete) bubble with a tail on its trailing edge.
class SpeechBubble extends StatelessWidget {
  const SpeechBubble({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final tail = spacing.md;
    return Semantics(
      liveRegion: true,
      child: CustomPaint(
        painter: _BubblePainter(color: colors.textPrimary, tail: tail),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            spacing.md,
            spacing.sm,
            spacing.md + tail,
            spacing.sm,
          ),
          child: Text(
            text,
            style: context.textStyles.kaku.copyWith(color: colors.background),
          ),
        ),
      ),
    );
  }
}

class _BubblePainter extends CustomPainter {
  const _BubblePainter({required this.color, required this.tail});

  final Color color;
  final double tail;

  @override
  void paint(Canvas canvas, Size size) {
    final right = size.width - tail;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(right, 0)
      ..lineTo(right, size.height * 0.55)
      ..lineTo(size.width, size.height * 0.85)
      ..lineTo(right, size.height * 0.85)
      ..lineTo(right, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_BubblePainter old) =>
      old.color != color || old.tail != tail;
}
