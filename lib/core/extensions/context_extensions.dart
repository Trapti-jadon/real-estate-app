import 'package:flutter/material.dart';

/// BuildContext helpers for theme and media queries.
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;

  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;

  bool get isKeyboardVisible => MediaQuery.viewInsetsOf(this).bottom > 0;
}
