import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';

// Temporary entry point while the old screens are removed. Replaced by the
// Phase 1 foundation in the next commit.
void main() {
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
