import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/app_motion.dart';
import '../../theme/theme_context.dart';
import 'kaku_painter.dart';

export 'kaku_painter.dart' show KakuPose;

/// Kaku the crow. Decorative: hidden from screen readers, so whatever Kaku
/// "says" must be real text next to it ([KakuSays]).
///
/// Kaku bobs once when it appears or changes pose, and pecks when tapped.
/// Every animation is finite (screens settle) and none plays with reduce
/// motion on.
///
/// Kaku always stands on something: the widget ends at its feet, so
/// whatever is laid out below (a block, a wire) is what it stands on. Where
/// nothing is, pass [ledge] for a short rooftop ledge under the feet.
class Kaku extends StatefulWidget {
  const Kaku({
    super.key,
    this.pose = KakuPose.watching,
    this.size = 88,
    this.ledge = false,
  });

  final KakuPose pose;

  /// Width; the height follows Kaku's proportions.
  final double size;

  /// Draw a ledge under the feet.
  final bool ledge;

  @override
  State<Kaku> createState() => _KakuState();
}

class _KakuState extends State<Kaku> with SingleTickerProviderStateMixin {
  late final AnimationController _bob = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  bool _greeted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_greeted) return;
    _greeted = true;
    _play();
  }

  @override
  void didUpdateWidget(Kaku old) {
    super.didUpdateWidget(old);
    if (old.pose != widget.pose) _play();
  }

  void _play() {
    if (AppMotion.reduceMotion(context)) return;
    _bob.forward(from: 0);
  }

  @override
  void dispose() {
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final light = Theme.of(context).brightness == Brightness.light;
    final inks = KakuInks(
      body: colors.crow,
      shade: colors.crowShade,
      edge: colors.crowEdge,
      beak: colors.signal,
      // The eye is always the lightest tone, on a soot or charcoal head.
      eye: light ? colors.surface : colors.textPrimary,
      pupil: colors.onSignal,
      legs: colors.textMuted,
    );
    final size = widget.size;
    final height = size * KakuPainter.box.height / KakuPainter.box.width;
    final hop = widget.pose == KakuPose.proud;
    final bird = GestureDetector(
      onTap: _play,
      child: AnimatedBuilder(
        animation: _bob,
        builder: (context, child) {
          final t = Curves.easeOut.transform(_bob.value);
          final lift = math.sin(math.pi * t) * height * (hop ? 0.14 : 0.05);
          // A peck: tip forward (to the left) and back, around the feet.
          final tip = math.sin(2 * math.pi * t) * (hop ? 0 : 0.07);
          return Transform.translate(
            offset: Offset(0, -lift),
            child: Transform.rotate(
              angle: -tip,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
          );
        },
        child: CustomPaint(
          size: Size(size, height),
          painter: KakuPainter(pose: widget.pose, inks: inks),
        ),
      ),
    );
    // End the layout at the feet; the empty strip below them overflows.
    final standing = Align(
      alignment: Alignment.topCenter,
      heightFactor: KakuPainter.feetY / KakuPainter.box.height,
      child: bird,
    );
    if (!widget.ledge) return ExcludeSemantics(child: standing);
    return ExcludeSemantics(
      child: SizedBox(
        width: size,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            standing,
            Padding(
              padding: EdgeInsets.only(left: size * 0.12, right: size * 0.04),
              child: SizedBox(
                height: (size / 32).clamp(2.0, 4.0),
                width: double.infinity,
                child: ColoredBox(color: colors.textMuted),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
