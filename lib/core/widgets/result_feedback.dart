import 'package:material_ui/material_ui.dart';

import '../error/result.dart';
import '../l10n/failure_messages.dart';
import '../l10n/l10n.dart';

/// Awaits [action] and, if it failed, tells the user why in a snack bar.
/// Returns whether it succeeded.
Future<bool> runWithFeedback(
  BuildContext context,
  Future<Result<void>> action,
) async {
  final result = await action;
  if (result case Err(:final failure)) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message(context.l10n))));
    }
    return false;
  }
  return true;
}
