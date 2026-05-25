import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_property_detail_controller.dart';

class ClientPropertyDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientPropertyDetailController>(
      () => ClientPropertyDetailController(),
    );
  }
}
