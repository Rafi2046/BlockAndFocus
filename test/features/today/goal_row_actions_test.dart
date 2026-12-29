import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/features/today/widgets/goal_row_actions.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  Widget actions({required bool done}) => GoalRowActions(
    isDone: done,
    canUndo: false,
    onStart: () {},
    onMarkDone: () {},
    onUndo: () {},
  );

  testWidgets('pending is an empty, unchecked box; done is a filled one', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpThemed(actions(done: false));
    expect(find.byIcon(Icons.check_box_outline_blank_sharp), findsOneWidget);
    expect(find.byIcon(Icons.check_box_sharp), findsNothing);
    expect(
      tester.getSemantics(find.byTooltip('I did it')),
      isSemantics(
        label: 'I did it',
        hasCheckedState: true,
        isChecked: false,
      ),
    );

    await tester.pumpThemed(actions(done: true));
    expect(find.byIcon(Icons.check_box_sharp), findsOneWidget);
    expect(find.byIcon(Icons.check_box_outline_blank_sharp), findsNothing);
    expect(
      tester.getSemantics(find.byIcon(Icons.check_box_sharp)),
      isSemantics(label: 'Done', hasCheckedState: true, isChecked: true),
    );
    handle.dispose();
  });
}
