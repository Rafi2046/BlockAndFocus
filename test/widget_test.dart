import 'package:goal_app/core/constants/app_strings.dart';
import 'package:goal_app/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app boots into the home screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: BlockAndFocusApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.homeTitle), findsOneWidget);
    expect(find.text(AppStrings.startFocus), findsOneWidget);
    expect(find.text(AppStrings.homeEmptyTitle), findsOneWidget);
  });
}
