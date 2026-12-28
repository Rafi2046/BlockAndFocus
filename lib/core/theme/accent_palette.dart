import 'package:material_ui/material_ui.dart';

/// A soft [fill] for badges and an [ink] for icons and text on it.
@immutable
final class AccentTone {
  const AccentTone(this.fill, this.ink);

  final Color fill;
  final Color ink;

  static AccentTone lerp(AccentTone a, AccentTone b, double t) =>
      AccentTone(Color.lerp(a.fill, b.fill, t)!, Color.lerp(a.ink, b.ink, t)!);
}

/// Accent colors users pick for goals, looked up by key. Ink meets AA
/// (4.5:1) on its fill, on surface and on background in both themes:
/// light 5.1–7.8, dark 6.6–11.6.
@immutable
final class AccentPalette extends ThemeExtension<AccentPalette> {
  const AccentPalette(this.tones);

  static const AccentPalette light = AccentPalette({
    'terracotta': AccentTone(Color(0xFFF8E1D8), Color(0xFFA23F24)),
    'honey': AccentTone(Color(0xFFFBEBC8), Color(0xFF8A5208)),
    'sage': AccentTone(Color(0xFFDDEBDF), Color(0xFF2F6B4A)),
    'teal': AccentTone(Color(0xFFD3ECEA), Color(0xFF1A6A66)),
    'sky': AccentTone(Color(0xFFDCE7F6), Color(0xFF2F5B9A)),
    'slate': AccentTone(Color(0xFFE3E5EA), Color(0xFF4A5263)),
  });

  static const AccentPalette dark = AccentPalette({
    'terracotta': AccentTone(Color(0xFF4A2A20), Color(0xFFF5A88C)),
    'honey': AccentTone(Color(0xFF4A3815), Color(0xFFFFC864)),
    'sage': AccentTone(Color(0xFF233A2C), Color(0xFF9AD4B0)),
    'teal': AccentTone(Color(0xFF1C3A38), Color(0xFF8AD6CF)),
    'sky': AccentTone(Color(0xFF1F2E47), Color(0xFFA9C4F0)),
    'slate': AccentTone(Color(0xFF2E323B), Color(0xFFC3C8D3)),
  });

  final Map<String, AccentTone> tones;

  AccentTone of(String key) => tones[key] ?? tones.values.first;

  @override
  AccentPalette copyWith() => this;

  @override
  AccentPalette lerp(AccentPalette? other, double t) {
    if (other == null) return this;
    return AccentPalette({
      for (final MapEntry(:key, :value) in tones.entries)
        key: AccentTone.lerp(value, other.of(key), t),
    });
  }
}
