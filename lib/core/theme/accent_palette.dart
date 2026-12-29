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

/// Accent colors users pick for goals, looked up by key (the keys are stored,
/// so they never change). Ink meets AA (4.5:1) on its fill, on surface and on
/// background in both themes: light 5.8–9.2, dark 6.6–12.3.
@immutable
final class AccentPalette extends ThemeExtension<AccentPalette> {
  const AccentPalette(this.tones);

  static const AccentPalette light = AccentPalette({
    'terracotta': AccentTone(Color(0xFFF2D9CF), Color(0xFF8E3519)),
    'honey': AccentTone(Color(0xFFF3E2B0), Color(0xFF6E4A00)),
    'sage': AccentTone(Color(0xFFD3E4D6), Color(0xFF24593C)),
    'teal': AccentTone(Color(0xFFCBE5E2), Color(0xFF12524F)),
    'sky': AccentTone(Color(0xFFD5E1F2), Color(0xFF284C80)),
    'slate': AccentTone(Color(0xFFDCDFE5), Color(0xFF3D4453)),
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
