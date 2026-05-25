import 'package:flutter/material.dart';
import 'package:real_estate_app/theme/app_dimensions.dart';

/// Reusable primary/secondary button.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        child: _child(context),
      );
    }
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: _child(context),
    );
  }

  Widget _child(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        height: AppDimensions.iconMd,
        width: AppDimensions.iconMd,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    return Text(label);
  }
}
