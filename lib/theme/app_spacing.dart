/// Consistent spacing, radius, and size tokens for layouts.
/// Pair with [ScreenUtil] in views for responsive scaling.
class AppSpacing {
  AppSpacing._();

  // ── Spacing scale ─────────────────────────────────────────────────────────
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;

  // ── Border radius ─────────────────────────────────────────────────────────
  static const double radiusXs = 6;
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 20;
  static const double radiusXl = 24;
  static const double radiusFull = 999;

  // ── Component sizes ───────────────────────────────────────────────────────
  static const double iconSm = 20;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 40;

  static const double buttonHeight = 52;
  static const double buttonHeightSm = 44;
  static const double appBarHeight = 56;
  static const double bottomNavHeight = 72;

  static const double cardElevation = 2;
  static const double cardElevationHover = 6;

  // ── Page layout ───────────────────────────────────────────────────────────
  static const double pagePaddingH = 20;
  static const double pagePaddingV = 16;
  static const double sectionGap = 28;
}
