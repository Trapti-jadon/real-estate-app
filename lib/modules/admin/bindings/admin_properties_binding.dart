import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/controllers/admin_properties_controller.dart';

class AdminPropertiesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AdminPropertiesController>(() => AdminPropertiesController());
  }
}
