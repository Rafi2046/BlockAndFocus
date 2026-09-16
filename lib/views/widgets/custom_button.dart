import 'package:flutter/material.dart';

import '../../core/constants/app_text_styles.dart';

enum CustomButtonVariant { filled, outlined }

/// Primary action button. Sizing and colours come from `AppTheme`, so this only
/// handles the variant switch, the loading state, and the optional icon.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = CustomButtonVariant.filled,
    this.icon,
    this.isLoading = false,
    this.expanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final CustomButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final child = isLoading
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20),
                const SizedBox(width: 8),
              ],
              Text(label, style: AppTextStyles.button),
            ],
          );

    final callback = isLoading ? null : onPressed;

    return switch (variant) {
      CustomButtonVariant.filled => ElevatedButton(onPressed: callback, child: child),
      CustomButtonVariant.outlined => OutlinedButton(onPressed: callback, child: child),
    };
  }
}
