/// User facing copy. Keeping it in one place keeps the door open for
/// localisation later without touching widget code.
abstract final class AppStrings {
  static const String appName = 'Block & Focus';
  static const String appTagline = 'Guard your attention.';

  // Home
  static const String homeTitle = 'Today';
  static const String homeEmptyTitle = 'Nothing scheduled';
  static const String homeEmptyMessage = 'Add a task to start your first focus session.';
  static const String addTask = 'Add task';
  static const String startFocus = 'Start focus';

  // Focus lock
  static const String focusLockTitle = 'Focus mode is on';
  static const String focusLockMessage = 'Stay with it. This screen unlocks when the session ends.';
  static const String focusRemaining = 'remaining';
  static const String endSession = 'End session';
  static const String endSessionConfirm = 'End this session early?';

  // Actions
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String retry = 'Retry';

  // Errors
  static const String genericError = 'Something went wrong. Please try again.';
  static const String noInternet = 'No internet connection.';
  static const String dbInitFailed = 'Could not open the local database.';
  static const String taskSaveFailed = 'Could not save the task.';
  static const String permissionDenied = 'Permission denied. Enable it in system settings to continue.';
  static const String nativeCallFailed = 'The device refused that request.';
}
