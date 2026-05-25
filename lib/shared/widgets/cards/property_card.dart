import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/core/enums/property_listing_type.dart';
import 'package:real_estate_app/core/utils/helpers.dart';
import 'package:real_estate_app/data/models/property_model.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// Premium reusable property card — Material 3, responsive, luxury styling.
///
/// ```dart
/// PropertyCard(
///   property: property,
///   onTap: () => openDetail(property.id),
///   onFavoriteTap: () => toggleFavorite(property.id),
///   isFavorite: isLiked,
/// )
/// ```
class PropertyCard extends StatelessWidget {
  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
    this.imageHeight,
    this.width,
    this.showListingBadge = true,
  });

  final PropertyModel property;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
  final bool isFavorite;
  final double? imageHeight;
  final double? width;
  final bool showListingBadge;

  double get _rating => property.rating ?? 4.8;

  String get _priceLabel {
    final price = Helpers.formatCurrency(property.price);
    if (property.listingType == PropertyListingType.rent ||
        property.listingType == PropertyListingType.lease) {
      return '$price/mo';
    }
    return price;
  }

  String get _listingLabel {
    switch (property.listingType) {
      case PropertyListingType.sale:
        return 'For Sale';
      case PropertyListingType.rent:
        return 'For Rent';
      case PropertyListingType.lease:
        return 'For Lease';
    }
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.radiusXl.r);

    return SizedBox(
      width: width,
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        elevation: 0,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: AppColors.border.withValues(alpha: 0.7)),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 28,
                  offset: Offset(0, 12),
                ),
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PropertyCardImage(
                  property: property,
                  height: imageHeight ?? 220.h,
                  rating: _rating,
                  isFavorite: isFavorite,
                  listingLabel: showListingBadge ? _listingLabel : null,
                  onFavoriteTap: onFavoriteTap,
                ),
                PropertyCardContent(
                  price: _priceLabel,
                  title: property.title,
                  address: property.address,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Image section ───────────────────────────────────────────────────────────

/// Large image area with gradient, favorite, rating, and optional badge.
class PropertyCardImage extends StatelessWidget {
  const PropertyCardImage({
    super.key,
    required this.property,
    required this.height,
    required this.rating,
    required this.isFavorite,
    this.listingLabel,
    this.onFavoriteTap,
  });

  final PropertyModel property;
  final double height;
  final double rating;
  final bool isFavorite;
  final String? listingLabel;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          PropertyCardImageLayer(property: property),
          const PropertyCardGradientOverlay(),
          if (listingLabel != null)
            Positioned(
              top: AppSpacing.md.h,
              left: AppSpacing.md.w,
              child: PropertyCardListingBadge(label: listingLabel!),
            ),
          Positioned(
            top: AppSpacing.md.h,
            right: AppSpacing.md.w,
            child: PropertyCardFavoriteButton(
              isFavorite: isFavorite,
              onTap: onFavoriteTap,
            ),
          ),
          Positioned(
            bottom: AppSpacing.md.h,
            left: AppSpacing.md.w,
            child: PropertyCardRatingBadge(rating: rating),
          ),
        ],
      ),
    );
  }
}

/// Network or placeholder property image.
class PropertyCardImageLayer extends StatelessWidget {
  const PropertyCardImageLayer({super.key, required this.property});

  final PropertyModel property;

  static const String _placeholderImage =
      'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800&q=80';

  @override
  Widget build(BuildContext context) {
    final url = property.imageUrl?.isNotEmpty == true
        ? property.imageUrl!
        : _placeholderImage;

    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (context, url) => const PropertyCardImagePlaceholder(),
      errorWidget: (context, url, error) => const PropertyCardImagePlaceholder(),
    );
  }
}

class PropertyCardImagePlaceholder extends StatelessWidget {
  const PropertyCardImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.3),
            AppColors.primaryLight.withValues(alpha: 0.2),
            AppColors.secondary.withValues(alpha: 0.15),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Iconsax.home_2,
          size: 64.sp,
          color: AppColors.primary.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}

/// Dark gradient overlay for text legibility on image.
class PropertyCardGradientOverlay extends StatelessWidget {
  const PropertyCardGradientOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x1A000000),
            Color(0x00000000),
            Color(0x8C000000),
          ],
          stops: [0.0, 0.4, 1.0],
        ),
      ),
    );
  }
}

class PropertyCardListingBadge extends StatelessWidget {
  const PropertyCardListingBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
      ),
      child: Text(
        label,
        style: AppTextStyles.badge().copyWith(fontSize: 11.sp),
      ),
    );
  }
}

class PropertyCardFavoriteButton extends StatelessWidget {
  const PropertyCardFavoriteButton({
    super.key,
    required this.isFavorite,
    this.onTap,
  });

  final bool isFavorite;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface.withValues(alpha: 0.94),
      shape: const CircleBorder(),
      elevation: AppSpacing.cardElevation,
      shadowColor: AppColors.shadow,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Icon(
            isFavorite ? Iconsax.heart5 : Iconsax.heart,
            size: 20.sp,
            color: isFavorite ? AppColors.error : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class PropertyCardRatingBadge extends StatelessWidget {
  const PropertyCardRatingBadge({super.key, required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Iconsax.star1, size: 14.sp, color: AppColors.secondary),
          SizedBox(width: 4.w),
          Text(
            rating.toStringAsFixed(1),
            style: AppTextStyles.labelMedium(color: AppColors.textPrimary)
                .copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

// ── Content section ─────────────────────────────────────────────────────────

/// Price, title, and address below the image.
class PropertyCardContent extends StatelessWidget {
  const PropertyCardContent({
    super.key,
    required this.price,
    required this.title,
    this.address,
  });

  final String price;
  final String title;
  final String? address;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.lg.w,
        AppSpacing.md.h,
        AppSpacing.lg.w,
        AppSpacing.lg.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(price, style: AppTextStyles.price().copyWith(fontSize: 20.sp)),
          SizedBox(height: AppSpacing.sm.h),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.titleMedium().copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 16.sp,
            ),
          ),
          if (address != null && address!.isNotEmpty) ...[
            SizedBox(height: AppSpacing.sm.h),
            PropertyCardAddressRow(address: address!),
          ],
        ],
      ),
    );
  }
}

class PropertyCardAddressRow extends StatelessWidget {
  const PropertyCardAddressRow({super.key, required this.address});

  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Iconsax.location,
          size: 16.sp,
          color: AppColors.textSecondary,
        ),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            address,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySmall(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
