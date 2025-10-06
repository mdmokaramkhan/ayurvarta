// lib/theme/text_theme_new.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';

class AppTextTheme {
  AppTextTheme._();

  // Light text theme with modern gray colors and Poppins font
  static TextTheme get textTheme => GoogleFonts.poppinsTextTheme().copyWith(
    // Display styles (largest text)
    displayLarge: GoogleFonts.poppins(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.25,
      color: const Color(0xFF111827), // Very dark gray
      height: 1.12,
    ),
    displayMedium: GoogleFonts.poppins(
      fontSize: 45,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: const Color(0xFF111827),
      height: 1.16,
    ),
    displaySmall: GoogleFonts.poppins(
      fontSize: 36,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: const Color(0xFF111827),
      height: 1.22,
    ),

    // Headline styles - Bold, modern dark gray for headlines
    headlineLarge: GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: FontWeight.w700, // Heavier weight for modern look
      letterSpacing: 0,
      color: const Color(0xFF374151), // Dark gray
      height: 1.25,
    ),
    headlineMedium: GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      color: const Color(0xFF374151),
      height: 1.29,
    ),
    headlineSmall: GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      color: const Color(0xFF374151),
      height: 1.33,
    ),

    // Title styles - Modern weights, medium gray for subheadings
    titleLarge: GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      color: const Color(0xFF374151), // Dark gray
      height: 1.27,
    ),
    titleMedium: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      color: const Color(0xFF374151),
      height: 1.50,
    ),
    titleSmall: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      color: const Color(0xFF374151),
      height: 1.43,
    ),

    // Body styles - Modern gray hierarchy
    bodyLarge: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: const Color(0xFF4B5563), // Medium gray
      height: 1.50,
    ),
    bodyMedium: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: const Color(0xFF6B7280), // Light gray
      height: 1.43,
    ),
    bodySmall: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: const Color(0xFF6B7280),
      height: 1.33,
    ),

    // Label styles - For buttons and small UI elements
    labelLarge: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      color: AppColors.textBody,
      height: 1.43,
    ),
    labelMedium: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      color: AppColors.textSecondary,
      height: 1.33,
    ),
    labelSmall: GoogleFonts.poppins(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      color: AppColors.textCaption, // Muted beige/gray (#BCAAA4)
      height: 1.45,
    ),
  );

  // Dark text theme
  static TextTheme get darkTextTheme => GoogleFonts.poppinsTextTheme().copyWith(
    // Display styles
    displayLarge: GoogleFonts.poppins(
      fontSize: 57,
      fontWeight: FontWeight.w400,
      letterSpacing: -0.25,
      color: AppColors.primaryLight, // Light green in dark mode
      height: 1.12,
    ),
    displayMedium: GoogleFonts.poppins(
      fontSize: 45,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: AppColors.primaryLight,
      height: 1.16,
    ),
    displaySmall: GoogleFonts.poppins(
      fontSize: 36,
      fontWeight: FontWeight.w400,
      letterSpacing: 0,
      color: AppColors.primaryLight,
      height: 1.22,
    ),

    // Headlines in dark mode
    headlineLarge: GoogleFonts.poppins(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      letterSpacing: 0,
      color: AppColors.primaryLight,
      height: 1.25,
    ),
    headlineMedium: GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      letterSpacing: 0,
      color: AppColors.primaryLight,
      height: 1.29,
    ),
    headlineSmall: GoogleFonts.poppins(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      color: AppColors.primaryLight,
      height: 1.33,
    ),

    // Titles in dark mode
    titleLarge: GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: 0,
      color: AppColors.secondaryLight,
      height: 1.27,
    ),
    titleMedium: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      color: AppColors.secondaryLight,
      height: 1.50,
    ),
    titleSmall: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      color: AppColors.secondaryLight,
      height: 1.43,
    ),

    // Body text in dark mode
    bodyLarge: GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      color: Colors.white,
      height: 1.50,
    ),
    bodyMedium: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.25,
      color: Colors.white70,
      height: 1.43,
    ),
    bodySmall: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.4,
      color: Colors.white60,
      height: 1.33,
    ),

    // Labels in dark mode
    labelLarge: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      color: Colors.white,
      height: 1.43,
    ),
    labelMedium: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      color: Colors.white70,
      height: 1.33,
    ),
    labelSmall: GoogleFonts.poppins(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      color: Colors.white54,
      height: 1.45,
    ),
  );

  // Custom text styles for specific Ayurvedic app needs

  // App bar title style
  static TextStyle get appBarTitle => GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: Colors.white,
    height: 1.2,
  );

  // Button text style
  static TextStyle get buttonText => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
    color: Colors.white,
    height: 1.43,
  );

  // Card title style
  static TextStyle get cardTitle => GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    color: AppColors.textPrimary,
    height: 1.22,
  );

  // Assessment question style
  static TextStyle get questionText => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    color: AppColors.textBody,
    height: 1.50,
  );
}
