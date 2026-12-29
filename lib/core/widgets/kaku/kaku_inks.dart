import 'package:material_ui/material_ui.dart';

/// Kaku's poses. See the design skill for when to use each.
enum KakuPose {
  /// Default: perched, one eye on you.
  watching,

  /// Beak open: something is waiting on the user.
  shouting,

  /// Head up, chest out: just after a completion.
  proud,

  /// Head tucked, eye shut: all done, or a rest day.
  asleep,

  /// Back turned, eye half shut: late-day reminders, still on your side.
  sulking,
}

/// Colors Kaku is drawn with, taken from the theme.
@immutable
final class KakuInks {
  const KakuInks({
    required this.body,
    required this.shade,
    required this.edge,
    required this.beak,
    required this.eye,
    required this.pupil,
    required this.legs,
  });

  final Color body;
  final Color shade;
  final Color edge;
  final Color beak;
  final Color eye;
  final Color pupil;
  final Color legs;

  @override
  bool operator ==(Object other) =>
      other is KakuInks &&
      other.body == body &&
      other.shade == shade &&
      other.edge == edge &&
      other.beak == beak &&
      other.eye == eye &&
      other.pupil == pupil &&
      other.legs == legs;

  @override
  int get hashCode => Object.hash(body, shade, edge, beak, eye, pupil, legs);
}
