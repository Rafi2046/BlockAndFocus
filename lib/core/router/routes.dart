/// Every route path in one place.
abstract final class Routes {
  static const String today = '/today';
  static const String streak = '/streak';
  static const String settings = '/settings';

  /// Debug builds only; not registered in release.
  static const String gallery = '/debug/gallery';
}
