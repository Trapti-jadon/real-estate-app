import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/admin/controllers/admin_dashboard_controller.dart';
import 'package:real_estate_app/modules/admin/widgets/admin_dashboard_header.dart';
import 'package:real_estate_app/theme/app_dimensions.dart';

class AdminDashboardView extends GetView<AdminDashboardController> {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.title.value))),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.spacingMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AdminDashboardHeader(),
            SizedBox(height: AppDimensions.spacingLg),
            Text('Admin module — add features here.'),
          ],
        ),
      ),
    );
  }
}
