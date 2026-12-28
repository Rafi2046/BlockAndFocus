import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_strings.dart';
import 'core/licenses.dart';
import 'core/theme/app_theme.dart';

// Temporary entry point until the foundation commit adds routing and l10n.
void main() {
  registerFontLicenses();
  runApp(const ProviderScope(child: GoalApp()));
}

class GoalApp extends StatelessWidget {
  const GoalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const Scaffold(body: Center(child: Text(AppStrings.appName))),
    );
  }
}
