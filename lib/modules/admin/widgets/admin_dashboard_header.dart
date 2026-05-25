import 'package:flutter/material.dart';
import 'package:real_estate_app/theme/app_colors.dart';
import 'package:real_estate_app/theme/app_dimensions.dart';

/// Admin dashboard header section.
class AdminDashboardHeader extends StatelessWidget {
  const AdminDashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: Row(
        children: [
          Icon(Icons.admin_panel_settings, color: AppColors.primary, size: AppDimensions.iconLg),
          const SizedBox(width: AppDimensions.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Admin Panel', style: Theme.of(context).textTheme.titleLarge),
                Text(
                  'Manage properties, users, and listings',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
