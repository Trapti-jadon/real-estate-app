import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_favorites_controller.dart';

class ClientFavoritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClientFavoritesController>(() => ClientFavoritesController());
  }
}
