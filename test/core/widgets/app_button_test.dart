import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/theme/app_colors.dart';
import 'package:goal_app/core/widgets/app_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('calls onPressed when tapped', (tester) async {
    var taps = 0;
    await tester.pumpThemed(AppButton(label: 'Start', onPressed: () => taps++));
    await tester.tap(find.byType(AppButton));
    expect(taps, 1);
  });

  testWidgets('ignores taps when disabled', (tester) async {
    await tester.pumpThemed(const AppButton(label: 'Start', onPressed: null));
    await tester.tap(find.byType(AppButton), warnIfMissed: false);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.enabled, isFalse);
  });

  testWidgets('shows a spinner and ignores taps while loading', (tester) async {
    var taps = 0;
    await tester.pumpThemed(
      AppButton(label: 'Saving', isLoading: true, onPressed: () => taps++),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Saving'), findsOneWidget);
    await tester.tap(find.byType(AppButton), warnIfMissed: false);
    expect(taps, 0);
  });

  testWidgets('every variant is at least 48dp in both directions', (
    tester,
  ) async {
    for (final variant in AppButtonVariant.values) {
      await tester.pumpThemed(
        AppButton(
          label: 'Go',
          variant: variant,
          icon: Icons.delete_outline,
          onPressed: () {},
        ),
      );
      final size = tester.getSize(find.byType(AppButton));
      expect(size.height, greaterThanOrEqualTo(48), reason: variant.name);
      expect(size.width, greaterThanOrEqualTo(48), reason: variant.name);
    }
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  });

  testWidgets('destructive uses the danger color and shows its icon', (
    tester,
  ) async {
    await tester.pumpThemed(
      AppButton(
        label: 'Delete goal',
        variant: AppButtonVariant.destructive,
        icon: Icons.delete_outline,
        onPressed: () {},
      ),
    );
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    final background = button.style!.backgroundColor!.resolve({});
    expect(background, AppColors.light.danger);
  });

  test('destructive without an icon is rejected', () {
    expect(
      () => AppButton(
        label: 'Delete',
        variant: AppButtonVariant.destructive,
        onPressed: () {},
      ),
      throwsAssertionError,
    );
  });

  testWidgets('long Bangla labels at 200% text do not overflow', (
    tester,
  ) async {
    await tester.pumpThemed(
      SizedBox(
        width: 320,
        child: AppButton(
          label: 'লক্ষ্য মুছে ফেলুন এবং নতুন করে শুরু করুন',
          onPressed: () {},
          expand: true,
        ),
      ),
      locale: const Locale('bn'),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });
}
