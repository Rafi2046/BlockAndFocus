import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// A modal sheet with a drag handle, a title and the app's surface styling.
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  /// Opens a sheet and completes with the value it was popped with.
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      // Above the shell's navigation bar, mini bar and floating button,
      // even when opened from inside a tab.
      useRootNavigator: true,
      builder: (context) => AppBottomSheet(title: title, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          spacing.xl,
          0,
          spacing.xl,
          spacing.xl + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: context.textTheme.titleLarge),
            ),
            SizedBox(height: spacing.lg),
            child,
          ],
        ),
      ),
    );
  }
}
