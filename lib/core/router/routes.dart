/// Every route path in one place.
abstract final class Routes {
  static const String today = '/today';
  static const String streak = '/streak';
  static const String settings = '/settings';

  static const String goalNew = '/today/goal/new';
  static const String archived = '/today/archived';
  static String goalDetails(int id) => '/today/goal/$id';
  static String goalEdit(int id) => '/today/goal/$id/edit';

  /// Full-screen focus view for one session.
  static String focus(int sessionId) => '/focus/$sessionId';

  /// Debug builds only; not registered in release.
  static const String gallery = '/debug/gallery';
}
