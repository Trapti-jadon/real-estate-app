import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_home_controller.dart';
import 'package:real_estate_app/shared/widgets/cards/property_card.dart';
import 'package:real_estate_app/shared/widgets/home/featured_property_banner.dart';
import 'package:real_estate_app/shared/widgets/home/featured_property_card.dart';
import 'package:real_estate_app/shared/widgets/home/home_greeting_header.dart';
import 'package:real_estate_app/shared/widgets/home/home_search_bar.dart';
import 'package:real_estate_app/shared/widgets/home/property_category_chip.dart';
import 'package:real_estate_app/shared/widgets/home/section_header.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// Premium home tab — scrollable sections with entrance animations.
class ClientHomeBody extends GetView<ClientHomeController> {
  const ClientHomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverToBoxAdapter(
          child: HomeGreetingHeader(
            userName: controller.userName,
            onNotificationTap: controller.onNotificationTap,
          ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08, end: 0),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md.h)),
        SliverToBoxAdapter(
          child: HomeSearchBar(
            controller: controller.searchController,
            onFilterTap: controller.openFilters,
          ).animate().fadeIn(delay: 80.ms, duration: 500.ms).slideY(begin: 0.06, end: 0),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg.h)),
        SliverToBoxAdapter(child: _SpotlightBanner()),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap.h)),
        SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Featured Properties',
            actionLabel: 'See all',
            onActionTap: controller.openSearch,
          ).animate().fadeIn(delay: 200.ms, duration: 450.ms),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md.h)),
        SliverToBoxAdapter(child: _FeaturedCarousel()),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap.h)),
        SliverToBoxAdapter(
          child: const SectionHeader(title: 'Categories')
              .animate()
              .fadeIn(delay: 280.ms, duration: 450.ms),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md.h)),
        SliverToBoxAdapter(child: _CategoryList()),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap.h)),
        SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Nearby Properties',
            actionLabel: 'Map',
            onActionTap: () {},
          ).animate().fadeIn(delay: 360.ms, duration: 450.ms),
        ),
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md.h)),
        _NearbyList(),
        SliverToBoxAdapter(child: SizedBox(height: 100.h)),
      ],
    );
  }
}

class _SpotlightBanner extends GetView<ClientHomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final property = controller.spotlightProperty;
      if (property == null) return const SizedBox.shrink();

      return FeaturedPropertyBanner(
        property: property,
        isFavorite: controller.isFavorite(property.id),
        onTap: () => controller.openPropertyDetail(property.id),
        onFavoriteTap: () => controller.toggleFavorite(property.id),
      )
          .animate()
          .fadeIn(delay: 120.ms, duration: 600.ms)
          .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic);
    });
  }
}

class _FeaturedCarousel extends GetView<ClientHomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final list = controller.carouselFeatured;
      if (list.isEmpty) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
          child: Text(
            'No more featured listings',
            style: AppTextStyles.bodySmall(),
          ),
        );
      }

      return SizedBox(
        height: 240.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
          itemCount: list.length,
          separatorBuilder: (context, index) => SizedBox(width: AppSpacing.md.w),
          itemBuilder: (_, index) {
            final property = list[index];
            return FeaturedPropertyCard(
              property: property,
              onTap: () => controller.openPropertyDetail(property.id),
            )
                .animate()
                .fadeIn(
                  delay: (180 + index * 60).ms,
                  duration: 450.ms,
                )
                .slideX(begin: 0.08, end: 0);
          },
        ),
      );
    });
  }
}

class _CategoryList extends GetView<ClientHomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: 46.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
          itemCount: controller.categories.length,
          separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm.w),
          itemBuilder: (_, index) {
            final category = controller.categories[index];
            return PropertyCategoryChip(
              category: category,
              isSelected: controller.selectedCategoryId.value == category.id,
              onTap: () => controller.selectCategory(category.id),
            );
          },
        ),
      ),
    );
  }
}

class _NearbyList extends GetView<ClientHomeController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final properties = controller.filteredNearby;

      if (properties.isEmpty) {
        return SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.xl.w),
            child: Center(
              child: Text(
                'No properties found',
                style: AppTextStyles.bodyMedium(color: AppColors.textTertiary),
              ),
            ),
          ),
        );
      }

      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final property = properties[index];
              return Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.lg.h),
                child: PropertyCard(
                  property: property,
                  isFavorite: controller.isFavorite(property.id),
                  onTap: () => controller.openPropertyDetail(property.id),
                  onFavoriteTap: () => controller.toggleFavorite(property.id),
                )
                    .animate()
                    .fadeIn(
                      delay: (400 + index * 50).ms,
                      duration: 400.ms,
                    )
                    .slideY(begin: 0.05, end: 0),
              );
            },
            childCount: properties.length,
          ),
        ),
      );
    });
  }
}
