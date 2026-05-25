import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/config/app_config.dart';
import 'package:real_estate_app/theme/splash_theme.dart';
import 'package:real_estate_app/theme/text_styles.dart';

/// App name + tagline with luxury typography animations.
class SplashBrandSection extends StatelessWidget {
  const SplashBrandSection({
    super.key,
    this.tagline = 'Find Your Dream Property',
  });

  final String tagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppConfig.appName,
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontSize: 34.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
            color: SplashTheme.cream,
            height: 1.15,
          ),
        )
            .animate()
            .fadeIn(delay: 320.ms, duration: 850.ms, curve: Curves.easeOut)
            .slideY(
              begin: 0.18,
              end: 0,
              delay: 320.ms,
              duration: 850.ms,
              curve: Curves.easeOutCubic,
            )
            .scale(
              begin: const Offset(0.96, 0.96),
              end: const Offset(1, 1),
              delay: 320.ms,
              duration: 850.ms,
            ),
        SizedBox(height: 14.h),
        _TaglineDivider(),
        SizedBox(height: 14.h),
        Text(
          tagline,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyLarge(color: SplashTheme.creamMuted).copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w300,
            letterSpacing: 0.6,
            fontStyle: FontStyle.italic,
          ),
        )
            .animate()
            .fadeIn(delay: 520.ms, duration: 800.ms)
            .slideY(begin: 0.14, end: 0, delay: 520.ms, duration: 800.ms),
      ],
    );
  }
}

class _TaglineDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52.w,
      height: 1.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            SplashTheme.luxuryGold.withValues(alpha: 0.7),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(2),
      ),
    )
        .animate()
        .fadeIn(delay: 480.ms, duration: 500.ms)
        .scaleX(begin: 0, end: 1, delay: 480.ms, duration: 750.ms, curve: Curves.easeOut);
  }
}
