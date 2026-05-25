import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_search_controller.dart';

class ClientSearchBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientSearchController>(() => ClientSearchController());
  }
}
