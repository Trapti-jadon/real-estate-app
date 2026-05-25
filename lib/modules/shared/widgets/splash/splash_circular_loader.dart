import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/theme/splash_theme.dart';

/// Premium circular loader — rotating gold arc with fade-in.
class SplashCircularLoader extends StatelessWidget {
  const SplashCircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48.w,
      height: 48.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: SplashTheme.luxuryGold.withValues(alpha: 0.18),
                width: 2,
              ),
            ),
          ),
          SizedBox(
            width: 40.w,
            height: 40.w,
            child: const _RotatingArc(),
          ),
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: SplashTheme.luxuryGold.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 650.ms, duration: 550.ms, curve: Curves.easeOut)
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1, 1),
          delay: 650.ms,
          duration: 500.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

class _RotatingArc extends StatelessWidget {
  const _RotatingArc();

  @override
  Widget build(BuildContext context) {
    return Animate(
      onPlay: (controller) => controller.repeat(),
      effects: [
        RotateEffect(
          duration: 1400.ms,
          curve: Curves.linear,
        ),
      ],
      child: CustomPaint(
        painter: _ArcPainter(),
      ),
    );
  }
}

class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 2.5;
    final rect = Offset(strokeWidth / 2, strokeWidth / 2) &
        Size(size.width - strokeWidth, size.height - strokeWidth);

    final paint = Paint()
      ..color = SplashTheme.luxuryGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 1.35,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
