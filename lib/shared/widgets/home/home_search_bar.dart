import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/theme/app_colors.dart';

/// Material 3 search field with filter action.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    required this.controller,
    this.onChanged,
    this.onFilterTap,
    this.hintText = 'Search city, area, or address',
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Expanded(
            child: SearchBar(
              controller: controller,
              onChanged: onChanged,
              hintText: hintText,
              leading: Icon(Iconsax.search_normal_1, size: 20.sp),
              elevation: WidgetStateProperty.all(0),
              backgroundColor: WidgetStateProperty.all(
                colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(horizontal: 12.w),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14.r),
            child: InkWell(
              onTap: onFilterTap,
              borderRadius: BorderRadius.circular(14.r),
              child: SizedBox(
                width: 48.w,
                height: 48.w,
                child: Icon(
                  Iconsax.setting_4,
                  color: Colors.white,
                  size: 22.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
