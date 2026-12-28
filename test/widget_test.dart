import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/constants/app_strings.dart';
import 'package:goal_app/main.dart';

void main() {
  testWidgets('app boots with the token theme', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: GoalApp()));
    expect(find.text(AppStrings.appName), findsOneWidget);
  });
}
