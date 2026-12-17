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
  // Inverted brand colors
  static const Color primary = Color(0xFFFF405A);
  static const Color secondary = Color(0xFFFF1A3C);

  // Inverted dark palette, retained under the existing names.
  static const Color darkBackground = Color(0xFFFFFFFF);
  static const Color darkSurface = Color(0xFFE5E5E5);
  static const Color darkSurfaceLight = Color(0xFFDBDBDB);
  static const Color darkText = Color(0xFF000000);
  static const Color darkTextSecondary = Color(0xFF7F7F7F);
  static const Color darkBorder = Color(0xFFCCCCCC);

  // Light theme aliases keep existing references consistent.
  static const Color lightBackground = darkBackground;
  static const Color lightSurface = darkSurface;
  static const Color lightSurfaceSecondary = darkSurfaceLight;
  static const Color lightText = darkText;
  static const Color lightTextSecondary = darkTextSecondary;
  static const Color lightBorder = darkBorder;

  // Inverted status colors
  static const Color success = Color(0xFFFF405A);
  static const Color error = Color(0xFF00ADAD);
  static const Color warning = Color(0xFF003EF8);

  // Inverted common colors
  static const Color white = Color(0xFF000000);
  static const Color black = Color(0xFFFFFFFF);
}
