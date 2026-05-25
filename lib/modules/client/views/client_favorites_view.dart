import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_favorites_controller.dart';

class ClientFavoritesView extends GetView<ClientFavoritesController> {
  const ClientFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.title.value))),
      body: const Center(child: Text('Client favorites — coming soon')),
    );
  }
}
