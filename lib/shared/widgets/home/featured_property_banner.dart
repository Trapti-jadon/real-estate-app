import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/core/enums/property_listing_type.dart';
import 'package:real_estate_app/core/utils/helpers.dart';
import 'package:real_estate_app/data/models/property_model.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// Large featured property hero banner.
class FeaturedPropertyBanner extends StatelessWidget {
  const FeaturedPropertyBanner({
    super.key,
    required this.property,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
  });

  final PropertyModel property;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;

  String get _listingLabel {
    switch (property.listingType) {
      case PropertyListingType.sale:
        return 'Featured · For Sale';
      case PropertyListingType.rent:
        return 'Featured · For Rent';
      case PropertyListingType.lease:
        return 'Featured · For Lease';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH.w),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
          child: Ink(
            height: 200.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primaryLight,
                  AppColors.primary.withValues(alpha: 0.85),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.28),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -20.w,
                  top: -20.h,
                  child: Icon(
                    Iconsax.building_4,
                    size: 160.sp,
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                Positioned(
                  top: AppSpacing.md.h,
                  right: AppSpacing.md.w,
                  child: _FavoriteButton(
                    isFavorite: isFavorite,
                    onTap: onFavoriteTap,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(AppSpacing.lg.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.secondary.withValues(alpha: 0.9),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm.r),
                        ),
                        child: Text(
                          _listingLabel,
                          style: AppTextStyles.badge(
                            color: AppColors.primaryDark,
                          ).copyWith(fontSize: 11.sp),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        property.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleLarge(
                          color: AppColors.textOnDark,
                        ).copyWith(fontSize: 20.sp),
                      ),
                      SizedBox(height: AppSpacing.sm.h),
                      Row(
                        children: [
                          Icon(
                            Iconsax.location,
                            size: 14.sp,
                            color: AppColors.textOnDark.withValues(alpha: 0.8),
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              property.address ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySmall(
                                color: AppColors.textOnDark.withValues(alpha: 0.85),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.sm.h),
                      Text(
                        Helpers.formatCurrency(property.price),
                        style: AppTextStyles.price(
                          color: AppColors.secondaryLight,
                        ).copyWith(fontSize: 22.sp),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({
    required this.isFavorite,
    this.onTap,
  });

  final bool isFavorite;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.2),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Icon(
            isFavorite ? Iconsax.heart5 : Iconsax.heart,
            size: 20.sp,
            color: isFavorite ? AppColors.error : Colors.white,
          ),
        ),
      ),
    );
  }
}
