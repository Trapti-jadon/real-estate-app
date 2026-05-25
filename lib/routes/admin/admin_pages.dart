import 'package:get/get.dart';
import 'package:real_estate_app/routes/app_pages.dart';
import 'package:real_estate_app/routes/app_routes.dart';

/// Admin routes filtered from [AppPages.routes].
class AdminPages {
  AdminPages._();

  static final List<GetPage> routes = AppPages.routes
      .where((page) => page.name.startsWith('/admin'))
      .toList();

  static const String dashboard = AppRoutes.adminDashboard;
  static const String properties = AppRoutes.adminProperties;
  static const String users = AppRoutes.adminUsers;
}
