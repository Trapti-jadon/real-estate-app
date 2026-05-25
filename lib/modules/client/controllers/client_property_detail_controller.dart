import 'package:get/get.dart';

class ClientPropertyDetailController extends GetxController {
  late final String propertyId;

  @override
  void onInit() {
    super.onInit();
    propertyId = Get.parameters['id'] ?? '';
  }
}
