import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_home_controller.dart';

class ClientHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientHomeController>(() => ClientHomeController());
  }
}
