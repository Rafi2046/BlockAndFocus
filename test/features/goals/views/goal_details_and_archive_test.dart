import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/pump_app.dart';

void main() {
  Future<ProviderContainer> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = await createTestContainer(
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
      ],
    );
    await tester.runAsync(
      () => container
          .read(goalRepositoryProvider)
          .create(GoalDraft.blank.copyWith(title: 'Read')),
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> openDetails(WidgetTester tester) async {
    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();
    expect(find.text('Last 7 days'), findsOneWidget);
  }

  testWidgets('details show the last 7 days with spoken labels', (
    tester,
  ) async {
    await start(tester);
    await openDetails(tester);
    expect(_dayLabel('Monday, December 28: Not done yet'), findsOneWidget);
    expect(_dayLabel('Tuesday, December 22: Before start'), findsOneWidget);
  });

  testWidgets('delete asks first, then removes the goal', (tester) async {
    final container = await start(tester);
    await openDetails(tester);
    await tester.tap(find.text('Delete goal'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this goal?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Last 7 days'), findsOneWidget);

    await tester.tap(find.text('Delete goal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete goal').last);
    await tester.pumpAndSettle();
    expect(find.text('Goal deleted'), findsOneWidget);
    expect(find.text('Nothing here? Then who do I nag?'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('archive, find it in the archive, restore it', (tester) async {
    final container = await start(tester);
    await openDetails(tester);
    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();
    expect(find.text('Goal archived'), findsOneWidget);
    expect(find.text('Nothing here? Then who do I nag?'), findsOneWidget);

    await tester.tap(find.byTooltip('Archived goals'));
    await tester.pumpAndSettle();
    expect(find.text('Read'), findsOneWidget);
    await tester.tap(find.text('Restore'));
    await tester.pumpAndSettle();
    expect(find.text('No archived goals'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Read'), findsOneWidget);
    expect(find.text('I did it'), findsOneWidget);
    await finishApp(tester, container);
  });
}

Finder _dayLabel(String label) => find.byWidgetPredicate(
  (widget) => widget is Semantics && widget.properties.label == label,
);
