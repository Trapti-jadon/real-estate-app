import 'package:get/get.dart';
import 'package:real_estate_app/routes/app_routes.dart';

class RoleSelectionController extends GetxController {
  void goToAdmin() => Get.offAllNamed(AppRoutes.adminDashboard);

  void goToClient() => Get.offAllNamed(AppRoutes.clientHome);
}
