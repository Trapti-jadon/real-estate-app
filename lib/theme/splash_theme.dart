import 'package:flutter/material.dart';

/// Luxury deep-green palette for the splash screen.
class SplashTheme {
  SplashTheme._();

  static const Color deepGreen = Color(0xFF0A1F1A);
  static const Color deepGreenMid = Color(0xFF0F2E26);
  static const Color deepGreenLight = Color(0xFF1B4D3E);
  static const Color luxuryGold = Color(0xFFC9A962);
  static const Color luxuryGoldLight = Color(0xFFE8D5A3);
  static const Color cream = Color(0xFFF8F6F0);
  static const Color creamMuted = Color(0xFFB8C4BE);

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      deepGreen,
      Color(0xFF0D2520),
      deepGreenMid,
    ],
    stops: [0.0, 0.5, 1.0],
  );

  static const LinearGradient logoRingGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      luxuryGold,
      luxuryGoldLight,
      Color(0xFF8B7355),
    ],
  );
}
