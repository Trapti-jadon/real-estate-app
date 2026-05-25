/// Central route name constants — use with [Get.toNamed] and [GetPage.name].
abstract class AppRoutes {
  AppRoutes._();

  // Global
  static const String splash = '/splash';
  static const String login = '/login';
  static const String roleSelection = '/role-selection';

  // Admin module
  static const String adminDashboard = '/admin/dashboard';
  static const String adminProperties = '/admin/properties';
  static const String adminUsers = '/admin/users';

  // Client module
  static const String clientHome = '/client/home';
  static const String clientSearch = '/client/search';
  static const String clientFavorites = '/client/favorites';
  static const String clientPropertyDetail = '/client/property/:id';

  /// `/client/property/prop_001`
  static String propertyDetailPath(String id) =>
      clientPropertyDetail.replaceFirst(':id', id);
}
