import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/modules/client/controllers/client_home_controller.dart';
import 'package:real_estate_app/modules/client/widgets/client_bottom_nav.dart';
import 'package:real_estate_app/modules/client/widgets/client_home_body.dart';
import 'package:real_estate_app/modules/client/widgets/client_tab_placeholder.dart';
import 'package:real_estate_app/theme/app_colors.dart';

class ClientHomeView extends GetView<ClientHomeController> {
  const ClientHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: controller.bottomNavIndex.value,
          children: const [
            ClientHomeBody(),
            ClientTabPlaceholder(
              title: 'Search',
              subtitle: 'Find properties by city, area, or keyword',
              icon: Iconsax.search_normal_1,
            ),
            ClientTabPlaceholder(
              title: 'Favorites',
              subtitle: 'Your saved properties will appear here',
              icon: Iconsax.heart5,
            ),
            ClientTabPlaceholder(
              title: 'Chat',
              subtitle: 'Message agents and schedule viewings',
              icon: Iconsax.message5,
            ),
            ClientTabPlaceholder(
              title: 'Profile',
              subtitle: 'Account settings coming soon',
              icon: Iconsax.profile_circle5,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => ClientBottomNav(
          currentIndex: controller.bottomNavIndex.value,
          onTap: controller.onBottomNavTap,
        ),
      ),
    );
  }
}
