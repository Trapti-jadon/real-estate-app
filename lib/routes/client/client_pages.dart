import 'package:get/get.dart';
import 'package:real_estate_app/routes/app_pages.dart';
import 'package:real_estate_app/routes/app_routes.dart';

/// Client routes filtered from [AppPages.routes].
class ClientPages {
  ClientPages._();

  static final List<GetPage> routes = AppPages.routes
      .where((page) => page.name.startsWith('/client'))
      .toList();

  static const String home = AppRoutes.clientHome;
  static const String search = AppRoutes.clientSearch;
  static const String favorites = AppRoutes.clientFavorites;
  static const String propertyDetail = AppRoutes.clientPropertyDetail;
}
