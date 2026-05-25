import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/bindings/admin_dashboard_binding.dart';
import 'package:real_estate_app/modules/admin/bindings/admin_properties_binding.dart';
import 'package:real_estate_app/modules/admin/bindings/admin_users_binding.dart';
import 'package:real_estate_app/modules/admin/views/admin_dashboard_view.dart';
import 'package:real_estate_app/modules/admin/views/admin_properties_view.dart';
import 'package:real_estate_app/modules/admin/views/admin_users_view.dart';
import 'package:real_estate_app/modules/client/bindings/client_favorites_binding.dart';
import 'package:real_estate_app/modules/client/bindings/client_home_binding.dart';
import 'package:real_estate_app/modules/client/bindings/client_property_detail_binding.dart';
import 'package:real_estate_app/modules/client/bindings/client_search_binding.dart';
import 'package:real_estate_app/modules/client/views/client_favorites_view.dart';
import 'package:real_estate_app/modules/client/views/client_home_view.dart';
import 'package:real_estate_app/modules/client/views/client_property_detail_view.dart';
import 'package:real_estate_app/modules/client/views/client_search_view.dart';
import 'package:real_estate_app/modules/shared/bindings/login_binding.dart';
import 'package:real_estate_app/modules/shared/bindings/role_selection_binding.dart';
import 'package:real_estate_app/modules/shared/bindings/splash_binding.dart';
import 'package:real_estate_app/modules/shared/views/login_view.dart';
import 'package:real_estate_app/modules/shared/views/role_selection_view.dart';
import 'package:real_estate_app/modules/shared/views/splash_view.dart';
import 'package:real_estate_app/routes/app_routes.dart';

/// GetX named routes — each page registers its own [Bindings].
class AppPages {
  AppPages._();

  static const String initial = AppRoutes.splash;

  static const Duration _transitionDuration = Duration(milliseconds: 300);
  static const Transition _transition = Transition.cupertino;

  static final List<GetPage<dynamic>> routes = <GetPage>[
    // ── Global ──────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.roleSelection,
      page: () => const RoleSelectionView(),
      binding: RoleSelectionBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),

    // ── Admin ─────────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboardView(),
      binding: AdminDashboardBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.adminProperties,
      page: () => const AdminPropertiesView(),
      binding: AdminPropertiesBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.adminUsers,
      page: () => const AdminUsersView(),
      binding: AdminUsersBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),

    // ── Client ────────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.clientHome,
      page: () => const ClientHomeView(),
      binding: ClientHomeBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.clientSearch,
      page: () => const ClientSearchView(),
      binding: ClientSearchBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.clientFavorites,
      page: () => const ClientFavoritesView(),
      binding: ClientFavoritesBinding(),
      transition: _transition,
      transitionDuration: _transitionDuration,
    ),
    GetPage(
      name: AppRoutes.clientPropertyDetail,
      page: () => const ClientPropertyDetailView(),
      binding: ClientPropertyDetailBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: _transitionDuration,
    ),
  ];

  static Future<T?>? toPropertyDetail<T>(String id) =>
      Get.toNamed<T>(AppRoutes.propertyDetailPath(id));
}
