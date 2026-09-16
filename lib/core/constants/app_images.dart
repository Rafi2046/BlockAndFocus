/// Asset paths. Every entry here must also be declared under `flutter/assets`
/// in `pubspec.yaml`, otherwise it fails at runtime rather than compile time.
abstract final class AppImages {
  static const String _images = 'assets/images';
  static const String _icons = 'assets/icons';

  static const String appLogo = '$_images/app_logo.png';
  static const String emptyTasks = '$_images/empty_tasks.png';
  static const String focusShield = '$_images/focus_shield.png';
  static const String onboardingFocus = '$_images/onboarding_focus.png';

  static const String iconBlock = '$_icons/block.svg';
  static const String iconTimer = '$_icons/timer.svg';
}
