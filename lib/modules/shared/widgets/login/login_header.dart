import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/config/app_config.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// Luxury property image header with gradient overlay and welcome copy.
class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
    this.imageUrl = _defaultHeaderImage,
    this.height,
  });

  static const String _defaultHeaderImage =
      'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1200&q=80';

  final String imageUrl;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final headerHeight = height ?? 0.42.sh;

    return SizedBox(
      height: headerHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            placeholder: (_, __) => const _HeaderPlaceholder(),
            errorWidget: (_, __, ___) => const _HeaderPlaceholder(),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.primaryDark.withValues(alpha: 0.35),
                  AppColors.primaryDark.withValues(alpha: 0.55),
                  AppColors.primaryDark.withValues(alpha: 0.88),
                ],
                stops: const [0.0, 0.45, 1.0],
              ),
            ),
          ),
          Positioned(
            left: AppSpacing.pagePaddingH.w,
            right: AppSpacing.pagePaddingH.w,
            bottom: 36.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back',
                  style: AppTextStyles.displayMedium(
                    color: AppColors.textOnDark,
                  ).copyWith(fontSize: 28.sp),
                ),
                SizedBox(height: AppSpacing.sm.h),
                Text(
                  'Sign in to explore ${AppConfig.appName}',
                  style: AppTextStyles.bodyLarge(
                    color: AppColors.textOnDark.withValues(alpha: 0.85),
                  ).copyWith(fontSize: 15.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderPlaceholder extends StatelessWidget {
  const _HeaderPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark,
            AppColors.primary,
            AppColors.primaryLight,
          ],
        ),
      ),
    );
  }
}
