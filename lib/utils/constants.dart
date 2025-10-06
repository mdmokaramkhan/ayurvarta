// lib/utils/constants.dart

import 'package:flutter/material.dart';

// App Colors - Extracted from AyurVarta Website Screenshot
class AppColors {
  // Primary green palette (extracted from website)
  static const primary = Color(0xFF2C4A3A); // Dark green from header/buttons
  static const primaryLight = Color(0xFFE8F0E8); // Very light green
  static const primaryDark = Color(0xFF1A2E22); // Darker green variant
  static const primaryContainer = Color(0xFFD0E0D0); // Light green container

  // Secondary orange/coral palette (from website)
  static const secondary = Color(0xFFE17B47); // Orange from "Your Dashboard" button
  static const secondaryLight = Color(0xFFFFF0E8); // Very light orange
  static const secondaryDark = Color(0xFFB85A32); // Darker orange
  static const secondaryContainer = Color(0xFFFFE0D0); // Light orange container

  // Accent colors (from lotus and website)
  static const accent = Color(0xFFD4B575); // Golden yellow from lotus petals
  static const accentLight = Color(0xFFF5F2E8); // Cream background from website
  static const accentDark = Color(0xFF4A7A8A); // Teal blue from lotus petals
  static const accentContainer = Color(0xFFF5F2E8); // Cream container

  // Dosha colors (from website lotus design)
  static const vata = Color(0xFF4A7A8A); // Teal from lotus petals for Vata (air/space)
  static const pitta = Color(0xFFE17B47); // Orange from website for Pitta (fire/water)
  static const kapha = Color(0xFF2C4A3A); // Primary green for Kapha (earth/water)

  // UI background colors (from website screenshot)
  static const background = Color(0xFFF5F2E8); // Cream background from website
  static const surface = Color(0xFFFFFFFF); // Pure white surfaces
  static const cardBackground = Color(0xFFF5F2E8); // Cream card background
  static const divider = Color(0xFFD0E0D0); // Light green divider

  // Text colors (from website)
  static const textPrimary = Color(0xFF2C4A3A); // Dark green for headlines (from website)
  static const textSecondary = Color(0xFF6B8A6B); // Medium green for subtext
  static const textBody = Color(0xFF2A2A2A); // Dark text for body
  static const textCaption = Color(0xFF8A8A8A); // Gray for captions
  static const textLight = Color(0xFFF5F2E8); // Cream for light text

  // Status colors (from website)
  static const success = Color(0xFF2C4A3A); // Primary green from website
  static const warning = Color(0xFFE17B47); // Orange from website
  static const error = Color(0xFFD44A3A); // Red variant for errors
  static const info = Color(0xFF4A7A8A); // Teal from lotus

  // Food category colors
  static const vegetables = Color(0xFF27AE60);

  // Modern color system (from website)
  static const modernPrimary = Color(0xFF2C4A3A); // Primary green from website
  static const modernSecondary = Color(0xFFE17B47); // Orange from website
  static const modernSuccess = Color(0xFF2C4A3A); // Primary green
  static const modernWarning = Color(0xFFE17B47); // Orange from website
  static const modernInfo = Color(0xFF4A7A8A); // Teal from lotus
  static const modernError = Color(0xFFD44A3A); // Red variant

  // Extended green palette (from website)
  static const green50 = Color(0xFFE8F0E8); // Very light green
  static const green100 = Color(0xFFD0E0D0); // Light green
  static const green600 = Color(0xFF2C4A3A); // Primary green
  static const green700 = Color(0xFF1A2E22); // Dark green

  // Extended orange palette (from website)
  static const orange50 = Color(0xFFFFF0E8); // Very light orange
  static const orange100 = Color(0xFFFFE0D0); // Light orange
  static const orange600 = Color(0xFFE17B47); // Primary orange
  static const orange700 = Color(0xFFB85A32); // Dark orange

  // Gray scale (from website)
  static const gray50 = Color(0xFFF5F2E8); // Cream background
  static const gray100 = Color(0xFFE8F0E8); // Very light green
  static const gray200 = Color(0xFFD0E0D0); // Light green
  static const gray300 = Color(0xFFD4B575); // Golden yellow
  static const gray400 = Color(0xFF8A8A8A); // Light gray text
  static const gray500 = Color(0xFF6B6B6B); // Medium gray
  static const gray600 = Color(0xFF2A2A2A); // Dark text
  static const gray700 = Color(0xFF2C4A3A); // Primary green
  static const gray800 = Color(0xFF1A2E22); // Dark green
  static const gray900 = Color(0xFF0F1A14); // Very dark green

  // Modern background (from website)
  static const modernBackground = Color(0xFFF5F2E8); // Cream background
  
  // AppBar gradient colors (dark cream/beige)
  static const appBarGradientStart = Color(0xFFE8E0D6); // Light cream
  static const appBarGradientEnd = Color(0xFFD4C4B0); // Darker beige
  static const appBarGradientDark = Color(0xFFC4B49A); // Even darker beige
  
  // Food category colors (from website lotus colors)
  static const fruits = Color(0xFFE17B47); // Orange from website
  static const grains = Color(0xFFD4B575); // Golden yellow
  static const proteins = Color(0xFF4A7A8A); // Teal blue
  static const dairy = Color(0xFF2C4A3A); // Primary green
  static const spices = Color(0xFFD44A3A); // Red variant
}

// App Strings
class AppStrings {
  // App info
  static const appName = "Ayurvarta";
  static const appTagline = "Your Ayurvedic Diet Companion";
  static const version = "1.0.0";

  // Authentication
  static const login = "Login";
  static const logout = "Logout";
  static const signup = "Sign Up";
  static const forgotPassword = "Forgot Password?";
  static const emailHint = "Enter your email";
  static const passwordHint = "Enter your password";
  static const confirmPasswordHint = "Confirm your password";
  static const nameHint = "Enter your full name";
  static const phoneHint = "Enter your phone number";

  // Navigation
  static const dashboard = "Dashboard";
  static const patients = "Patients";
  static const dietCharts = "Diet Charts";
  static const foodDatabase = "Food Database";
  static const analytics = "Analytics";
  static const settings = "Settings";
  static const profile = "Profile";

  // Patient management
  static const patientListTitle = "Patient List";
  static const addPatient = "Add Patient";
  static const editPatient = "Edit Patient";
  static const patientProfile = "Patient Profile";
  static const patientHistory = "Patient History";

  // Diet management
  static const dietChartTitle = "Diet Chart";
  static const createDietChart = "Create Diet Chart";
  static const generateDietChart = "Generate AI Diet Chart";
  static const editDietChart = "Edit Diet Chart";
  static const viewDietChart = "View Diet Chart";
  static const printDietChart = "Print Diet Chart";

  // Dosha related
  static const doshaAnalysis = "Dosha Analysis";
  static const vataDosha = "Vata";
  static const pittaDosha = "Pitta";
  static const kaphaDosha = "Kapha";
  static const doshaBalance = "Dosha Balance";

  // Food related
  static const foodItem = "Food Item";
  static const nutritionInfo = "Nutrition Information";
  static const ayurvedicProperties = "Ayurvedic Properties";
  static const calories = "Calories";
  static const protein = "Protein";
  static const carbs = "Carbohydrates";
  static const fat = "Fat";
  static const fiber = "Fiber";

  // General UI
  static const save = "Save";
  static const cancel = "Cancel";
  static const delete = "Delete";
  static const edit = "Edit";
  static const add = "Add";
  static const search = "Search";
  static const filter = "Filter";
  static const reset = "Reset";
  static const loading = "Loading...";
  static const noData = "No data available";
  static const error = "Error";
  static const success = "Success";

  // Messages
  static const loginSuccess = "Login successful";
  static const loginError = "Login failed. Please check your credentials";
  static const patientSaved = "Patient information saved successfully";
  static const dietChartGenerated = "Diet chart generated successfully";
  static const networkError = "Network error. Please check your connection";
}

// API Configuration
class ApiConfig {
  static const baseUrl = "https://api.ayurvarta.com";
  static const version = "v1";

  // Endpoints
  static const login = "/auth/login";
  static const register = "/auth/register";
  static const logout = "/auth/logout";

  static const patients = "/patients";
  static const dietCharts = "/diet-charts";
  static const foodDatabase = "/foods";
  static const generateDiet = "/ai/generate-diet";
  static const doshaAnalysis = "/ai/dosha-analysis";

  // Timeouts
  static const connectionTimeout = Duration(seconds: 30);
  static const receiveTimeout = Duration(seconds: 30);
}

// App Configuration
class AppConfig {
  static const maxPatients = 1000;
  static const maxDietCharts = 5000;
  static const cacheExpiryHours = 24;
  static const maxImageSize = 5 * 1024 * 1024; // 5MB

  // Pagination
  static const defaultPageSize = 20;
  static const maxPageSize = 100;

  // Local storage keys
  static const userTokenKey = "user_token";
  static const userProfileKey = "user_profile";
  static const settingsKey = "app_settings";
  static const cachedPatientsKey = "cached_patients";
}

// Doshas and Ayurvedic Constants
class AyurvedicConstants {
  // Dosha types
  static const List<String> doshas = ["Vata", "Pitta", "Kapha"];

  // Taste categories (Rasa)
  static const List<String> tastes = [
    "Sweet",
    "Sour",
    "Salty",
    "Pungent",
    "Bitter",
    "Astringent",
  ];

  // Food qualities (Guna)
  static const List<String> qualities = [
    "Heavy",
    "Light",
    "Oily",
    "Dry",
    "Hot",
    "Cold",
    "Rough",
    "Smooth",
    "Dense",
    "Liquid",
  ];

  // Meal times
  static const List<String> mealTimes = [
    "Early Morning",
    "Breakfast",
    "Mid Morning",
    "Lunch",
    "Evening Snack",
    "Dinner",
    "Before Bed",
  ];

  // Body constitution types
  static const List<String> bodyTypes = [
    "Thin",
    "Medium",
    "Heavy",
    "Athletic",
    "Overweight",
  ];

  // Activity levels
  static const List<String> activityLevels = [
    "Sedentary",
    "Light",
    "Moderate",
    "Active",
    "Very Active",
  ];
}

// Validation Constants
class ValidationConstants {
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int maxEmailLength = 100;
  static const int maxPhoneLength = 15;

  // Age limits
  static const int minAge = 1;
  static const int maxAge = 120;

  // BMI ranges
  static const double minBMI = 10.0;
  static const double maxBMI = 50.0;

  // Weight ranges (in kg)
  static const double minWeight = 1.0;
  static const double maxWeight = 300.0;

  // Height ranges (in cm)
  static const double minHeight = 30.0;
  static const double maxHeight = 250.0;
}

// UI Constants
class UIConstants {
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // Border radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;

  // Font sizes
  static const double fontSizeXS = 12.0;
  static const double fontSizeS = 14.0;
  static const double fontSizeM = 16.0;
  static const double fontSizeL = 18.0;
  static const double fontSizeXL = 24.0;
  static const double fontSizeXXL = 32.0;

  // Icon sizes
  static const double iconSizeS = 16.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;
  static const double iconSizeXL = 48.0;

  // Elevation
  static const double elevationS = 2.0;
  static const double elevationM = 4.0;
  static const double elevationL = 8.0;
}

// Modern Design System
class ModernDesign {
  ModernDesign._();

  // Spacing System (8px grid)
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing28 = 28.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;

  // Border Radius System
  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;
  static const double radius20 = 20.0;
  static const double radius24 = 24.0;

  // Shadow System
  static final List<BoxShadow> shadowSmall = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static final List<BoxShadow> shadowMedium = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];

  static final List<BoxShadow> shadowLarge = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 15,
      offset: const Offset(0, 6),
    ),
  ];

  // Card Decorations
  static BoxDecoration get cardDecoration => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radius20),
    boxShadow: shadowMedium,
  );

  static BoxDecoration get primaryCardDecoration => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radius20),
    border: Border.all(color: AppColors.modernPrimary, width: 2),
    boxShadow: shadowLarge,
  );

  // Gradient Decorations
  static BoxDecoration get primaryGradientDecoration => BoxDecoration(
    gradient: const LinearGradient(
      colors: [AppColors.modernPrimary, AppColors.modernSecondary],
    ),
    borderRadius: BorderRadius.circular(radius16),
  );

  static BoxDecoration get successGradientDecoration => BoxDecoration(
    gradient: LinearGradient(
      colors: [
        AppColors.modernSuccess,
        AppColors.modernSuccess.withOpacity(0.8),
      ],
    ),
    borderRadius: BorderRadius.circular(radius12),
  );

  // Icon Container Decorations
  static BoxDecoration iconContainerDecoration(Color color) => BoxDecoration(
    color: color.withOpacity(0.1),
    borderRadius: BorderRadius.circular(radius12),
  );

  static BoxDecoration iconContainerGradient(Color color) => BoxDecoration(
    gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
    borderRadius: BorderRadius.circular(radius12),
  );
}
