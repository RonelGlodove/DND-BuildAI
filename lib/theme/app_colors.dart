/*
Original dark palette backup:

import 'package:material_ui/material_ui.dart';

class AppColors {
  static const Color primary = Color(0xFF00BFA5);
  static const Color secondary = Color(0xFF00E5C3);
  static const Color darkBackground = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkSurfaceLight = Color(0xFF242424);
  static const Color darkText = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFF808080);
  static const Color darkBorder = Color(0xFF333333);
  static const Color lightBackground = Color(0xFFF8FAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSecondary = Color(0xFFF0F4F3);
  static const Color lightText = Color(0xFF171717);
  static const Color lightTextSecondary = Color(0xFF757575);
  static const Color lightBorder = Color(0xFFE0E5E4);
  static const Color success = Color(0xFF00BFA5);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFC107);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
}
*/
import 'package:material_ui/material_ui.dart';

class AppColors {
  static const AppPalette light = AppPalette(
    primary: Color(0xFFFF405A),
    secondary: Color(0xFFFF1A3C),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFE5E5E5),
    surfaceLight: Color(0xFFDBDBDB),
    text: Color(0xFF000000),
    textSecondary: Color(0xFF7F7F7F),
    border: Color(0xFFCCCCCC),
    success: Color(0xFFFF405A),
    error: Color(0xFF00ADAD),
    warning: Color(0xFF003EF8),
    white: Color(0xFF000000),
    black: Color(0xFFFFFFFF),
  );

  static const AppPalette dark = AppPalette(
    primary: Color(0xFF00BFA5),
    secondary: Color(0xFF00E5C3),
    background: Color(0xFF000000),
    surface: Color(0xFF1A1A1A),
    surfaceLight: Color(0xFF242424),
    text: Color(0xFFFFFFFF),
    textSecondary: Color(0xFF808080),
    border: Color(0xFF333333),
    success: Color(0xFF00BFA5),
    error: Color(0xFFFF5252),
    warning: Color(0xFFFFC107),
    white: Color(0xFFFFFFFF),
    black: Color(0xFF000000),
  );

  static AppPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

class AppPalette {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color surfaceLight;
  final Color text;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color error;
  final Color warning;
  final Color white;
  final Color black;

  const AppPalette({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.surfaceLight,
    required this.text,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.error,
    required this.warning,
    required this.white,
    required this.black,
  });
}
