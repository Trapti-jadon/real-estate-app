import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_spacing.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// Tab item for [FloatingBottomNavBar].
class FloatingNavItem {
  const FloatingNavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Premium floating bottom navigation with animated selection pill.
class FloatingBottomNavBar extends StatelessWidget {
  const FloatingBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = defaultItems,
    this.horizontalMargin,
  });

  static const List<FloatingNavItem> defaultItems = [
    FloatingNavItem(
      icon: Iconsax.home,
      selectedIcon: Iconsax.home_2,
      label: 'Home',
    ),
    FloatingNavItem(
      icon: Iconsax.search_normal,
      selectedIcon: Iconsax.search_normal_1,
      label: 'Search',
    ),
    FloatingNavItem(
      icon: Iconsax.heart,
      selectedIcon: Iconsax.heart5,
      label: 'Favorites',
    ),
    FloatingNavItem(
      icon: Iconsax.message,
      selectedIcon: Iconsax.message5,
      label: 'Chat',
    ),
    FloatingNavItem(
      icon: Iconsax.user,
      selectedIcon: Iconsax.profile_circle5,
      label: 'Profile',
    ),
  ];

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<FloatingNavItem> items;
  final double? horizontalMargin;

  static const Duration _animDuration = Duration(milliseconds: 320);
  static const Curve _animCurve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    final margin = horizontalMargin ?? AppSpacing.pagePaddingH.w;

    return Padding(
      padding: EdgeInsets.fromLTRB(margin, 0, margin, AppSpacing.md.h),
      child: Material(
        color: Colors.transparent,
        elevation: 0,
        child: Container(
          height: 72.h,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl.r),
            border: Border.all(
              color: AppColors.border.withValues(alpha: 0.6),
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 32,
                offset: Offset(0, 12),
              ),
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final count = items.length;
              final itemWidth = constraints.maxWidth / count;
              const pillInset = 6.0;

              return Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedPositioned(
                    duration: _animDuration,
                    curve: _animCurve,
                    left: itemWidth * currentIndex + pillInset,
                    top: pillInset.h,
                    bottom: pillInset.h,
                    width: itemWidth - (pillInset * 2),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer.withValues(alpha: 0.65),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusLg.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.12),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(count, (index) {
                      final item = items[index];
                      final selected = index == currentIndex;
                      return Expanded(
                        child: _NavItem(
                          item: item,
                          selected: selected,
                          onTap: () => onTap(index),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final FloatingNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg.r),
        splashColor: AppColors.primary.withValues(alpha: 0.08),
        highlightColor: AppColors.primary.withValues(alpha: 0.04),
        child: SizedBox(
          height: 72.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: selected ? 1.08 : 1.0,
                duration: FloatingBottomNavBar._animDuration,
                curve: FloatingBottomNavBar._animCurve,
                child: AnimatedSwitcher(
                  duration: FloatingBottomNavBar._animDuration,
                  switchInCurve: FloatingBottomNavBar._animCurve,
                  switchOutCurve: FloatingBottomNavBar._animCurve,
                  child: Icon(
                    selected ? item.selectedIcon : item.icon,
                    key: ValueKey(selected),
                    size: 24.sp,
                    color: selected ? AppColors.primary : AppColors.textTertiary,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              AnimatedDefaultTextStyle(
                duration: FloatingBottomNavBar._animDuration,
                curve: FloatingBottomNavBar._animCurve,
                style: selected
                    ? AppTextStyles.labelSmall(color: AppColors.primary)
                        .copyWith(fontWeight: FontWeight.w700, fontSize: 10.sp)
                    : AppTextStyles.labelSmall()
                        .copyWith(fontSize: 10.sp),
                child: Text(item.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
