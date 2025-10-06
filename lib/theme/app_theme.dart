// lib/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'color_scheme.dart';
import 'text_theme.dart';
import 'component_themes.dart';
import 'theme_extensions.dart';

class AppTheme {
  AppTheme._();

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Color scheme
      colorScheme: AppColorScheme.lightColorScheme,
      primarySwatch: _createMaterialColor(const Color(0xFF2C4A3A)),
      primaryColor: const Color(0xFF2C4A3A),
      scaffoldBackgroundColor: const Color(0xFFF5F2E8), // Cream/beige background

      // Text theme
      textTheme: AppTextTheme.textTheme,

      // Component themes
      appBarTheme: AppComponentThemes.appBarTheme,
      cardTheme: AppComponentThemes.cardTheme,
      elevatedButtonTheme: AppComponentThemes.elevatedButtonTheme,
      textButtonTheme: AppComponentThemes.textButtonTheme,
      outlinedButtonTheme: AppComponentThemes.outlinedButtonTheme,
      inputDecorationTheme: AppComponentThemes.inputDecorationTheme,
      iconTheme: AppComponentThemes.iconTheme,
      dividerTheme: AppComponentThemes.dividerTheme,
      floatingActionButtonTheme: AppComponentThemes.floatingActionButtonTheme,
      bottomNavigationBarTheme: AppComponentThemes.bottomNavigationBarTheme,
      chipTheme: AppComponentThemes.chipTheme,
      dialogTheme: AppComponentThemes.dialogTheme,
      snackBarTheme: AppComponentThemes.snackBarTheme,
      tabBarTheme: AppComponentThemes.tabBarTheme,
      switchTheme: AppComponentThemes.switchTheme,
      checkboxTheme: AppComponentThemes.checkboxTheme,
      radioTheme: AppComponentThemes.radioTheme,
      sliderTheme: AppComponentThemes.sliderTheme,
      progressIndicatorTheme: AppComponentThemes.progressIndicatorTheme,
      listTileTheme: AppComponentThemes.listTileTheme,
      expansionTileTheme: AppComponentThemes.expansionTileTheme,

      // Visual density
      visualDensity: VisualDensity.adaptivePlatformDensity,

      // Theme extensions
      extensions: <ThemeExtension<dynamic>>[ModernThemeExtension.light],

      // Page transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // Color scheme
      colorScheme: AppColorScheme.darkColorScheme,
      primarySwatch: _createMaterialColor(const Color(0xFF2C4A3A)),
      primaryColor: const Color(0xFF2C4A3A),
      scaffoldBackgroundColor: const Color(0xFF121212),

      // Text theme
      textTheme: AppTextTheme.darkTextTheme,

      // Component themes
      appBarTheme: AppComponentThemes.darkAppBarTheme,
      cardTheme: AppComponentThemes.darkCardTheme,
      elevatedButtonTheme: AppComponentThemes.elevatedButtonTheme,
      textButtonTheme: AppComponentThemes.textButtonTheme,
      outlinedButtonTheme: AppComponentThemes.outlinedButtonTheme,
      inputDecorationTheme: AppComponentThemes.darkInputDecorationTheme,
      iconTheme: AppComponentThemes.darkIconTheme,
      dividerTheme: AppComponentThemes.darkDividerTheme,
      floatingActionButtonTheme: AppComponentThemes.floatingActionButtonTheme,
      bottomNavigationBarTheme: AppComponentThemes.darkBottomNavigationBarTheme,
      chipTheme: AppComponentThemes.darkChipTheme,
      dialogTheme: AppComponentThemes.darkDialogTheme,
      snackBarTheme: AppComponentThemes.darkSnackBarTheme,
      tabBarTheme: AppComponentThemes.darkTabBarTheme,
      switchTheme: AppComponentThemes.switchTheme,
      checkboxTheme: AppComponentThemes.checkboxTheme,
      radioTheme: AppComponentThemes.radioTheme,
      sliderTheme: AppComponentThemes.sliderTheme,
      progressIndicatorTheme: AppComponentThemes.progressIndicatorTheme,
      listTileTheme: AppComponentThemes.darkListTileTheme,
      expansionTileTheme: AppComponentThemes.darkExpansionTileTheme,

      // Visual density
      visualDensity: VisualDensity.adaptivePlatformDensity,

      // Theme extensions
      extensions: <ThemeExtension<dynamic>>[ModernThemeExtension.dark],

      // Page transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  // Helper method to create MaterialColor from Color
  static MaterialColor _createMaterialColor(Color color) {
    List strengths = <double>[.05];
    Map<int, Color> swatch = {};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (final strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}


