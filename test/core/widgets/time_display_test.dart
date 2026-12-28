import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/widgets/time_display.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  test('formats minutes and hours, never negative', () {
    expect(TimeDisplay.format(0), '00:00');
    expect(TimeDisplay.format(65), '01:05');
    expect(TimeDisplay.format(3725), '1:02:05');
    expect(TimeDisplay.format(-5), '00:00');
  });

  test('uses Bangla digits for Bangla', () {
    expect(TimeDisplay.digitsFor('bn').join(), '০১২৩৪৫৬৭৮৯');
    expect(TimeDisplay.digitsFor('en').join(), '0123456789');
  });

  for (final locale in [const Locale('en'), const Locale('bn')]) {
    testWidgets('width never changes as the time changes ($locale)', (
      tester,
    ) async {
      final widths = <double>{};
      for (final seconds in [0, 111, 659, 1111, 1438, 3599]) {
        await tester.pumpThemed(
          Center(child: TimeDisplay(seconds: seconds)),
          locale: locale,
        );
        widths.add(tester.getSize(find.byType(TimeDisplay)).width);
      }
      expect(widths, hasLength(1));
    });
  }

  testWidgets('shows Bangla digits and speaks minutes left', (tester) async {
    await tester.pumpThemed(
      const Center(child: TimeDisplay(seconds: 725)),
      locale: const Locale('bn'),
    );
    expect(find.text('১'), findsOneWidget);
    expect(find.text('২'), findsOneWidget);
    expect(find.text('৫'), findsOneWidget);
    expect(find.bySemanticsLabel('১৩ মিনিট বাকি'), findsOneWidget);

    await tester.pumpThemed(const Center(child: TimeDisplay(seconds: 61)));
    expect(find.bySemanticsLabel('2 minutes left'), findsOneWidget);
  });
}
