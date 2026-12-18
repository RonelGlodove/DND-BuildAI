import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  // DARK THEME
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    scaffoldBackgroundColor: AppColors.dark.background,

    colorScheme: ColorScheme.dark(
      primary: AppColors.dark.primary,
      secondary: AppColors.dark.secondary,
      surface: AppColors.dark.surface,
      error: AppColors.dark.error,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.dark.background,
      foregroundColor: AppColors.dark.text,
      elevation: 0,
    ),

    cardTheme: CardThemeData(
      color: AppColors.dark.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.dark.text,
      contentTextStyle: TextStyle(color: AppColors.dark.background),
      actionTextColor: AppColors.dark.primary,
    ),

    inputDecorationTheme: _inputTheme(AppColors.dark),
  );

  // LIGHT THEME
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.light.background,

    colorScheme: ColorScheme.light(
      primary: AppColors.light.primary,
      secondary: AppColors.light.secondary,
      surface: AppColors.light.surface,
      error: AppColors.light.error,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.light.background,
      foregroundColor: AppColors.light.text,
      elevation: 0,
    ),

    cardTheme: CardThemeData(
      color: AppColors.light.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.light.text,
      contentTextStyle: TextStyle(color: AppColors.light.background),
      actionTextColor: AppColors.light.primary,
    ),

    inputDecorationTheme: _inputTheme(AppColors.light),
  );

  // SHARED INPUT STYLES
  static InputDecorationTheme _inputTheme(AppPalette colors) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      hintStyle: TextStyle(color: colors.textSecondary),
      labelStyle: TextStyle(color: colors.textSecondary),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: colors.border),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: colors.error),
      ),
    );
  }
}
