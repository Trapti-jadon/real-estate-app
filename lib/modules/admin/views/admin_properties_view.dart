import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/controllers/admin_properties_controller.dart';

class AdminPropertiesView extends GetView<AdminPropertiesController> {
  const AdminPropertiesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.title.value))),
      body: const Center(child: Text('Admin properties — coming soon')),
    );
  }
}
