import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/helpers.dart';
import '../widgets/custom_button.dart';

/// Full screen overlay shown while a focus session is running. System back is
/// intercepted so leaving is a deliberate choice.
class FocusLockScreen extends StatefulWidget {
  const FocusLockScreen({super.key, required this.duration});

  final Duration duration;

  @override
  State<FocusLockScreen> createState() => _FocusLockScreenState();
}

class _FocusLockScreenState extends State<FocusLockScreen> {
  late Duration _remaining = widget.duration;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _onTick(Timer timer) {
    if (_remaining.inSeconds <= 1) {
      timer.cancel();
      setState(() => _remaining = Duration.zero);
      if (mounted) Navigator.of(context).maybePop();
      return;
    }
    setState(() => _remaining -= const Duration(seconds: 1));
  }

  Future<void> _confirmEnd() async {
    final shouldEnd = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.endSessionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text(AppStrings.endSession),
          ),
        ],
      ),
    );

    if (shouldEnd == true && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.duration.inSeconds == 0
        ? 1.0
        : 1 - (_remaining.inSeconds / widget.duration.inSeconds);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmEnd();
      },
      child: Scaffold(
        backgroundColor: AppColors.lockOverlay,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                const Icon(Icons.shield_outlined, size: 56, color: AppColors.accent),
                const SizedBox(height: 24),
                Text(
                  AppStrings.focusLockTitle,
                  style: AppTextStyles.headlineLarge.copyWith(
                    color: AppColors.textPrimaryDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Text(
                  Helpers.formatDuration(_remaining),
                  style: AppTextStyles.timer.copyWith(color: AppColors.textPrimaryDark),
                ),
                Text(
                  AppStrings.focusRemaining,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textSecondaryDark,
                  ),
                ),
                const SizedBox(height: 32),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    minHeight: 6,
                    backgroundColor: AppColors.surfaceDark,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  AppStrings.focusLockMessage,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondaryDark,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Spacer(),
                CustomButton(
                  label: AppStrings.endSession,
                  variant: CustomButtonVariant.outlined,
                  onPressed: _confirmEnd,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
