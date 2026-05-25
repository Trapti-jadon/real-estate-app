import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/shared/controllers/role_selection_controller.dart';
import 'package:real_estate_app/shared/widgets/buttons/app_button.dart';
import 'package:real_estate_app/theme/app_dimensions.dart';

class RoleSelectionView extends GetView<RoleSelectionController> {
  const RoleSelectionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Role')),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choose a module to explore',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.spacingXl),
            AppButton(
              label: 'Admin',
              onPressed: controller.goToAdmin,
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            AppButton(
              label: 'Client',
              onPressed: controller.goToClient,
            ),
          ],
        ),
      ),
    );
  }
}
