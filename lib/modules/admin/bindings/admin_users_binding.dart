import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/controllers/admin_users_controller.dart';

class AdminUsersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminUsersController>(() => AdminUsersController());
  }
}
