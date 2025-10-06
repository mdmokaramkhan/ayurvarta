// lib/theme/color_scheme.dart

import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AppColorScheme {
  AppColorScheme._();

  // Light Color Scheme - AyurVarta Website Screenshot Colors
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,

    // Primary green colors (from website screenshot)
    primary: AppColors.primary, // Dark green from header (#2C4A3A)
    onPrimary: Colors.white,
    primaryContainer: AppColors.primaryContainer, // Light green container
    onPrimaryContainer: AppColors.primaryDark, // Darker green

    // Secondary orange colors (from website screenshot)
    secondary: AppColors.secondary, // Orange from "Your Dashboard" (#E17B47)
    onSecondary: Colors.white,
    secondaryContainer: AppColors.secondaryContainer, // Light orange
    onSecondaryContainer: AppColors.secondaryDark, // Dark orange

    // Tertiary accent colors (from lotus design)
    tertiary: AppColors.accent, // Golden yellow from lotus (#D4B575)
    onTertiary: AppColors.textBody, // Dark text
    tertiaryContainer: AppColors.accentContainer, // Cream background
    onTertiaryContainer: AppColors.accentDark, // Teal from lotus

    // Error colors - website-matched red-orange
    error: AppColors.error, // Using secondary orange for errors
    onError: Colors.white,
    errorContainer: AppColors.secondaryContainer, // --orange-100
    onErrorContainer: AppColors.secondaryDark, // --orange-700

    // Background colors - cream/beige theme
    background: AppColors.background, // Cream/beige background (#F5F2E8)
    onBackground: AppColors.textBody, // Dark text
    // Surface colors - cream/beige surfaces
    surface: AppColors.background, // Cream/beige surfaces instead of white
    onSurface: AppColors.textBody, // Dark text
    surfaceVariant: AppColors.cardBackground, // Cream cards
    onSurfaceVariant: AppColors.textSecondary, // Medium green text
    // Other colors
    outline: AppColors.divider, // Light green divider
    outlineVariant: AppColors.primaryLight, // Very light green
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: AppColors.textPrimary,
    onInverseSurface: Colors.white,
    inversePrimary: AppColors.primaryLight,
    surfaceTint: AppColors.primary,
  );

  // Dark Color Scheme
  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,

    // Primary colors
    primary: AppColors.primaryLight,
    onPrimary: AppColors.primaryDark,
    primaryContainer: AppColors.primaryDark,
    onPrimaryContainer: AppColors.primaryLight,

    // Secondary colors
    secondary: Color(0xFFBBA9E0),
    onSecondary: Color(0xFF3D2E7B),
    secondaryContainer: Color(0xFF544394),
    onSecondaryContainer: Color(0xFFE8DDF7),

    // Tertiary colors
    tertiary: Color(0xFFFFB4AB),
    onTertiary: Color(0xFF690005),
    tertiaryContainer: Color(0xFF93000A),
    onTertiaryContainer: Color(0xFFFFDAD6),

    // Error colors
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),

    // Background colors
    background: Color(0xFF121212),
    onBackground: Color(0xFFE6E1E5),

    // Surface colors
    surface: Color(0xFF1E1E1E),
    onSurface: Color(0xFFE6E1E5),
    surfaceVariant: Color(0xFF2A2A2A),
    onSurfaceVariant: Color(0xFFCAC4D0),

    // Other colors
    outline: Color(0xFF938F99),
    outlineVariant: Color(0xFF49454F),
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: Color(0xFFE6E1E5),
    onInverseSurface: Color(0xFF313033),
    inversePrimary: AppColors.primary,
    surfaceTint: AppColors.primaryLight,
  );

  // Dosha-specific color schemes
  static const Map<String, ColorScheme> doshaColorSchemes = {
    'vata': ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.vata,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFE8DDF7),
      onPrimaryContainer: Color(0xFF2D1B69),
      secondary: AppColors.primary,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.primaryLight,
      onSecondaryContainer: AppColors.primaryDark,
      tertiary: AppColors.kapha,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFD1ECFF),
      onTertiaryContainer: Color(0xFF001D36),
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      background: AppColors.background,
      onBackground: AppColors.textPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      surfaceVariant: AppColors.cardBackground,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.divider,
      outlineVariant: Color(0xFFE0E6ED),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.textPrimary,
      onInverseSurface: Colors.white,
      inversePrimary: Color(0xFFBBA9E0),
      surfaceTint: AppColors.vata,
    ),

    'pitta': ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.pitta,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFFFE5E1),
      onPrimaryContainer: Color(0xFF690005),
      secondary: AppColors.primary,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.primaryLight,
      onSecondaryContainer: AppColors.primaryDark,
      tertiary: AppColors.vata,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFE8DDF7),
      onTertiaryContainer: Color(0xFF2D1B69),
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      background: AppColors.background,
      onBackground: AppColors.textPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      surfaceVariant: AppColors.cardBackground,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.divider,
      outlineVariant: Color(0xFFE0E6ED),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.textPrimary,
      onInverseSurface: Colors.white,
      inversePrimary: Color(0xFFFFB4AB),
      surfaceTint: AppColors.pitta,
    ),

    'kapha': ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.kapha,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFD1ECFF),
      onPrimaryContainer: Color(0xFF001D36),
      secondary: AppColors.primary,
      onSecondary: Colors.white,
      secondaryContainer: AppColors.primaryLight,
      onSecondaryContainer: AppColors.primaryDark,
      tertiary: AppColors.pitta,
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFFFE5E1),
      onTertiaryContainer: Color(0xFF690005),
      error: AppColors.error,
      onError: Colors.white,
      errorContainer: Color(0xFFFFDAD6),
      onErrorContainer: Color(0xFF410002),
      background: AppColors.background,
      onBackground: AppColors.textPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      surfaceVariant: AppColors.cardBackground,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.divider,
      outlineVariant: Color(0xFFE0E6ED),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: AppColors.textPrimary,
      onInverseSurface: Colors.white,
      inversePrimary: Color(0xFF9ACBFA),
      surfaceTint: AppColors.kapha,
    ),
  };
}
