import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/data/models/property_model.dart';
import 'package:real_estate_app/dummy_data/categories_dummy.dart';
import 'package:real_estate_app/dummy_data/dummy_data_provider.dart';
import 'package:real_estate_app/routes/app_pages.dart';
import 'package:real_estate_app/routes/app_routes.dart';

class ClientHomeController extends GetxController {
  final searchController = TextEditingController();

  final bottomNavIndex = 0.obs;
  final selectedCategoryId = 'all'.obs;
  final searchQuery = ''.obs;

  final categories = <PropertyCategory>[].obs;
  final featuredProperties = <PropertyModel>[].obs;
  final nearbyProperties = <PropertyModel>[].obs;
  final favoriteIds = <String>{}.obs;

  final userName = DummyDataProvider.clientUser.name;

  /// Hero banner property (first featured).
  PropertyModel? get spotlightProperty =>
      featuredProperties.isNotEmpty ? featuredProperties.first : null;

  /// Horizontal list (remaining featured after banner).
  List<PropertyModel> get carouselFeatured {
    if (featuredProperties.length <= 1) return featuredProperties;
    return featuredProperties.sublist(1);
  }

  List<PropertyModel> get filteredNearby {
    var list = nearbyProperties.toList();
    if (searchQuery.value.isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      list = list
          .where(
            (p) =>
                p.title.toLowerCase().contains(q) ||
                (p.address?.toLowerCase().contains(q) ?? false),
          )
          .toList();
    }
    return list;
  }

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
    searchController.addListener(() {
      searchQuery.value = searchController.text;
    });
  }

  void _loadDummyData() {
    categories.assignAll(DummyDataProvider.categories);
    featuredProperties.assignAll(DummyDataProvider.featuredProperties);
    nearbyProperties.assignAll(DummyDataProvider.nearbyProperties);
  }

  void onBottomNavTap(int index) {
    if (bottomNavIndex.value == index) return;
    bottomNavIndex.value = index;
  }

  void selectCategory(String id) => selectedCategoryId.value = id;

  void openPropertyDetail(String id) => AppPages.toPropertyDetail(id);

  bool isFavorite(String id) => favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (favoriteIds.contains(id)) {
      favoriteIds.remove(id);
    } else {
      favoriteIds.add(id);
    }
    favoriteIds.refresh();
  }

  void openSearch() => Get.toNamed(AppRoutes.clientSearch);

  void openFilters() => Get.snackbar(
        'Filters',
        'Filter options coming soon',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );

  void onNotificationTap() => Get.snackbar(
        'Notifications',
        'No new alerts',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
