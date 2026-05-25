import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/controllers/admin_users_controller.dart';

class AdminUsersView extends GetView<AdminUsersController> {
  const AdminUsersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.title.value))),
      body: const Center(child: Text('Admin users — coming soon')),
    );
  }
}
