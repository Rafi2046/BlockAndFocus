import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/theme/app_colors.dart';
import 'package:goal_app/core/theme/app_theme.dart';
import 'package:goal_app/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final (name, theme, colors) in [
    ('light', AppTheme.light, AppColors.light),
    ('dark', AppTheme.dark, AppColors.dark),
  ]) {
    group(name, () {
      test('every text style has zero letter spacing', () {
        final t = theme.textTheme;
        final styles = [
          t.displayLarge,
          t.displayMedium,
          t.displaySmall,
          t.headlineLarge,
          t.headlineMedium,
          t.headlineSmall,
          t.titleLarge,
          t.titleMedium,
          t.titleSmall,
          t.bodyLarge,
          t.bodyMedium,
          t.bodySmall,
          t.labelLarge,
          t.labelMedium,
          t.labelSmall,
        ];
        for (final style in styles) {
          expect(style?.letterSpacing, 0);
        }
        final extra = theme.extension<AppTextStyles>()!;
        expect(extra.numeral.letterSpacing, 0);
        expect(extra.numeralSmall.letterSpacing, 0);
      });

      test('selected segments use primary, never the streak color', () {
        final style = theme.segmentedButtonTheme.style!;
        const selected = {WidgetState.selected};
        expect(style.backgroundColor!.resolve(selected), colors.primary);
        expect(style.foregroundColor!.resolve(selected), colors.onPrimary);
        expect(theme.colorScheme.secondary, isNot(colors.streak));
        expect(theme.colorScheme.secondaryContainer, isNot(colors.streak));
      });

      test('danger is distinct from primary', () {
        expect(colors.danger, isNot(colors.primary));
        expect(colors.dangerInk, isNot(colors.primary));
      });
    });
  }

  test('selected chips are filled primary, unselected are not', () {
    for (final theme in [AppTheme.light, AppTheme.dark]) {
      final colors = theme.extension<AppColors>()!;
      final fill = theme.chipTheme.color!;
      expect(fill.resolve({WidgetState.selected}), colors.primary);
      expect(fill.resolve({}), isNot(colors.primary));
      expect(theme.chipTheme.labelStyle!.color is WidgetStateColor, isTrue);
    }
  });
}
