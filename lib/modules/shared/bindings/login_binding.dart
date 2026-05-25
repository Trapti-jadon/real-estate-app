import 'package:get/get.dart';
import 'package:real_estate_app/modules/shared/controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
