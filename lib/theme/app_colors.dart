import 'package:flutter/material.dart';

/// Deep green luxury palette for the real estate app (light theme).
class AppColors {
  AppColors._();

  // ── Brand — deep green luxury ─────────────────────────────────────────────
  static const Color primary = Color(0xFF0F3D2E);
  static const Color primaryDark = Color(0xFF0A2A20);
  static const Color primaryLight = Color(0xFF1B5E47);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color primaryContainer = Color(0xFFD4E8E0);
  static const Color onPrimaryContainer = Color(0xFF0A2A20);

  // ── Accent — champagne gold ───────────────────────────────────────────────
  static const Color secondary = Color(0xFFC9A962);
  static const Color secondaryLight = Color(0xFFE8D5A3);
  static const Color onSecondary = Color(0xFF1A1A1A);

  static const Color accent = Color(0xFFE9C46A);
  static const Color accentMuted = Color(0xFFF4E8C8);

  // ── Surfaces — soft backgrounds ───────────────────────────────────────────
  static const Color background = Color(0xFFF5F7F6);
  static const Color backgroundSoft = Color(0xFFEEF2F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFFAFCFB);
  static const Color surfaceContainer = Color(0xFFE8EDEA);
  static const Color surfaceContainerHigh = Color(0xFFDCE5E1);

  // ── Text ────────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A2421);
  static const Color textSecondary = Color(0xFF5C6B66);
  static const Color textTertiary = Color(0xFF8A9691);
  static const Color textOnDark = Color(0xFFF8FAF9);

  // ── Borders & dividers ────────────────────────────────────────────────────
  static const Color border = Color(0xFFD8E0DC);
  static const Color borderLight = Color(0xFFE8EDEA);
  static const Color divider = Color(0xFFE2E9E6);

  // ── Semantic ──────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF2D6A4F);
  static const Color warning = Color(0xFFE9A319);
  static const Color error = Color(0xFFC45C4A);
  static const Color info = Color(0xFF457B9D);

  // ── Shadows & overlays ──────────────────────────────────────────────────────
  static const Color shadow = Color(0x1A0F3D2E);
  static const Color overlay = Color(0x660A2A20);

  // ── Legacy aliases (backward compatibility) ─────────────────────────────────
  static const Color backgroundLight = background;
  static const Color surfaceLight = surface;
  static const Color textPrimaryLight = textPrimary;
  static const Color textSecondaryLight = textSecondary;
}
