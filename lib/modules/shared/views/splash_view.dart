import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/shared/controllers/splash_controller.dart';
import 'package:real_estate_app/modules/shared/widgets/splash/splash_animated_logo.dart';
import 'package:real_estate_app/modules/shared/widgets/splash/splash_brand_section.dart';
import 'package:real_estate_app/modules/shared/widgets/splash/splash_circular_loader.dart';
import 'package:real_estate_app/theme/splash_theme.dart';

/// Premium luxury splash — [SplashController] handles navigation.
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: SplashTheme.luxuryGold,
          onPrimary: SplashTheme.deepGreen,
          surface: SplashTheme.deepGreenMid,
          onSurface: SplashTheme.cream,
        ),
      ),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: SplashTheme.backgroundGradient,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _AmbientGlow(top: -100.h, left: -80.w, size: 260.w, opacity: 0.1),
              _AmbientGlow(
                bottom: 80.h,
                right: -60.w,
                size: 200.w,
                opacity: 0.07,
              ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 28.w),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      const SplashAnimatedLogo(),
                      SizedBox(height: 40.h),
                      const SplashBrandSection(),
                      const Spacer(flex: 4),
                      const SplashCircularLoader(),
                      SizedBox(height: 52.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow({
    required this.size,
    required this.opacity,
    this.top,
    this.left,
    this.bottom,
    this.right,
  });

  final double? top;
  final double? left;
  final double? bottom;
  final double? right;
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: SplashTheme.luxuryGold.withValues(alpha: opacity),
                blurRadius: size * 0.45,
                spreadRadius: size * 0.08,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
