import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:real_estate_app/theme/app_colors.dart';

/// Reusable typography tokens — [GoogleFonts.poppins].
class AppTextStyles {
  AppTextStyles._();

  static TextStyle get _base => GoogleFonts.poppins();

  /// Font family for [ThemeData.fontFamily].
  static String? get fontFamily => _base.fontFamily;

  // ── Display & headlines ───────────────────────────────────────────────────
  static TextStyle displayLarge({Color? color}) => _base.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        height: 1.2,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle displayMedium({Color? color}) => _base.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        height: 1.25,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle headlineLarge({Color? color}) => _base.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        height: 1.3,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle headlineMedium({Color? color}) => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle headlineSmall({Color? color}) => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: color ?? AppColors.textPrimary,
      );

  // ── Titles ────────────────────────────────────────────────────────────────
  static TextStyle titleLarge({Color? color}) => _base.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle titleMedium({Color? color}) => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle titleSmall({Color? color}) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: color ?? AppColors.textPrimary,
      );

  // ── Body ──────────────────────────────────────────────────────────────────
  static TextStyle bodyLarge({Color? color}) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle bodyMedium({Color? color}) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color ?? AppColors.textSecondary,
      );

  static TextStyle bodySmall({Color? color}) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: color ?? AppColors.textTertiary,
      );

  // ── Labels & captions ─────────────────────────────────────────────────────
  static TextStyle labelLarge({Color? color}) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        height: 1.3,
        color: color ?? AppColors.textPrimary,
      );

  static TextStyle labelMedium({Color? color}) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        height: 1.3,
        color: color ?? AppColors.textSecondary,
      );

  static TextStyle labelSmall({Color? color}) => _base.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.4,
        height: 1.3,
        color: color ?? AppColors.textTertiary,
      );

  static TextStyle caption({Color? color}) => _base.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        height: 1.35,
        color: color ?? AppColors.textTertiary,
      );

  // ── Special — price, badge ──────────────────────────────────────────────────
  static TextStyle price({Color? color}) => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: color ?? AppColors.primary,
      );

  static TextStyle badge({Color? color}) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.onPrimary,
      );

  /// Full Material 3 [TextTheme] for [ThemeData].
  static TextTheme get textTheme => TextTheme(
        displayLarge: displayLarge(),
        displayMedium: displayMedium(),
        headlineLarge: headlineLarge(),
        headlineMedium: headlineMedium(),
        headlineSmall: headlineSmall(),
        titleLarge: titleLarge(),
        titleMedium: titleMedium(),
        titleSmall: titleSmall(),
        bodyLarge: bodyLarge(),
        bodyMedium: bodyMedium(),
        bodySmall: bodySmall(),
        labelLarge: labelLarge(),
        labelMedium: labelMedium(),
        labelSmall: labelSmall(),
      );
}
