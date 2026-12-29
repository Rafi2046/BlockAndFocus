import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

enum AppButtonVariant {
  primary,

  /// Signal yellow: the one focal action on a screen, on a plain page.
  signal,
  secondary,
  text,
  destructive,
}

/// The app's one button: sharp corners, at least 48dp tall, takes no taps
/// while loading. Inside the yellow focal block, use the block's theme (see
/// `FocalBlock`), so primary and text buttons turn soot.
///
/// [AppButtonVariant.destructive] must carry an [icon] and a label that names
/// the action ("Delete goal"), so the danger isn't conveyed by color alone.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = false,
  }) : assert(
         variant != AppButtonVariant.destructive || icon != null,
         'Destructive buttons need an icon, not color alone.',
       );

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;

  /// Fill the available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final callback = isLoading ? null : onPressed;
    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(
        Size(spacing.minTouchTarget, spacing.minTouchTarget),
      ),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: spacing.xl, vertical: spacing.md),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: context.radii.mdAll),
      ),
      textStyle: WidgetStatePropertyAll(context.textTheme.labelLarge),
    );
    final content = _ButtonContent(
      label: label,
      icon: icon,
      isLoading: isLoading,
    );

    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: callback,
        style: style,
        child: content,
      ),
      AppButtonVariant.signal => FilledButton(
        onPressed: callback,
        style: style.copyWith(
          backgroundColor: WidgetStatePropertyAll(colors.signal),
          foregroundColor: WidgetStatePropertyAll(colors.onSignal),
        ),
        child: content,
      ),
      AppButtonVariant.destructive => FilledButton(
        onPressed: callback,
        style: style.copyWith(
          backgroundColor: WidgetStatePropertyAll(colors.danger),
          foregroundColor: WidgetStatePropertyAll(colors.onDanger),
        ),
        child: content,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: callback,
        style: style.copyWith(
          side: WidgetStatePropertyAll(BorderSide(color: colors.outline)),
          // Plain text color: in dark mode primary is the signal yellow,
          // which belongs to one action per screen.
          foregroundColor: WidgetStatePropertyAll(colors.textPrimary),
        ),
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: callback,
        style: style,
        child: content,
      ),
    };

    return Semantics(
      button: true,
      enabled: callback != null,
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.isLoading,
  });

  final String label;
  final IconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final iconSize = IconTheme.of(context).size ?? spacing.xl;
    final Widget? leading = isLoading
        ? SizedBox.square(
            dimension: iconSize * 0.8,
            child: const CircularProgressIndicator(strokeWidth: 2),
          )
        : (icon == null ? null : Icon(icon));
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leading != null) ...[leading, SizedBox(width: spacing.sm)],
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
  }
}
