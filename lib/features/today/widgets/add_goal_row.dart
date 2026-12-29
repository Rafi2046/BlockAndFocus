import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';

/// "Add goal" as the last quiet row of Today, once a goal exists (the empty
/// state has its own button). A row, not a floating button, so it never
/// covers a goal's actions.
class AddGoalRow extends StatelessWidget {
  const AddGoalRow({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      child: HairlineRow(
        onTap: () => context.push(Routes.goalNew),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 40,
              child: Icon(Icons.add_sharp, color: colors.textPrimary),
            ),
            SizedBox(width: context.spacing.md),
            Expanded(
              child: Text(
                context.l10n.addGoal,
                style: context.textTheme.labelLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
