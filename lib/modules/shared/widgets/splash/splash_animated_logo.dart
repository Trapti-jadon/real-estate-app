import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:real_estate_app/theme/splash_theme.dart';

/// Center building logo — fade + scale entrance with subtle pulse.
class SplashAnimatedLogo extends StatelessWidget {
  const SplashAnimatedLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 136.w,
      height: 136.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            SplashTheme.luxuryGold.withValues(alpha: 0.2),
            Colors.transparent,
          ],
        ),
        border: Border.all(
          color: SplashTheme.luxuryGold.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: SplashTheme.luxuryGold.withValues(alpha: 0.18),
            blurRadius: 40,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Container(
        margin: EdgeInsets.all(11.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: SplashTheme.logoRingGradient,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(
          Iconsax.building_4,
          size: 54.sp,
          color: SplashTheme.deepGreen,
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 900.ms, curve: Curves.easeOut)
        .scale(
          begin: const Offset(0.68, 0.68),
          end: const Offset(1, 1),
          duration: 1100.ms,
          curve: Curves.easeOutBack,
        )
        .then(delay: 500.ms)
        .shimmer(
          duration: 2400.ms,
          color: SplashTheme.luxuryGoldLight.withValues(alpha: 0.3),
        )
        .animate(onPlay: (c) => c.repeat(reverse: true))
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(1.04, 1.04),
          duration: 2200.ms,
          curve: Curves.easeInOut,
        );
  }
}
