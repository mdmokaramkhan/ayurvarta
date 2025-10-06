// lib/theme/component_themes.dart

import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AppComponentThemes {
  AppComponentThemes._();

  // AppBar Theme - Modern minimal design
  static const AppBarTheme appBarTheme = AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: AppColors.textPrimary, // Dark green text from website
    elevation: 0,
    shadowColor: Colors.transparent,
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary, // Dark green from website
      letterSpacing: 0,
    ),
    iconTheme: IconThemeData(
      color: AppColors.textPrimary, // Dark green icons
      size: 20,
    ),
    actionsIconTheme: IconThemeData(
      color: AppColors.textPrimary, // Dark green icons
      size: 20,
    ),
  );

  // AppBar gradient decoration (to be used in AppBar flexibleSpace)
  static const BoxDecoration appBarGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.appBarGradientStart, // Light cream/beige
        AppColors.appBarGradientEnd, // Darker beige
      ],
      stops: [0.0, 1.0],
    ),
  );

  static const AppBarTheme darkAppBarTheme = AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Colors.white,
    elevation: UIConstants.elevationM,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: UIConstants.fontSizeL,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    iconTheme: IconThemeData(color: Colors.white, size: UIConstants.iconSizeM),
  );

  // Card Theme - Modern minimal with subtle shadows
  static final CardThemeData cardTheme = CardThemeData(
    color: Colors.white, // Pure white cards
    elevation: 0, // No elevation, using custom shadows
    shadowColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20), // Modern rounded corners
    ),
    margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
  );

  static final CardThemeData darkCardTheme = CardThemeData(
    color: const Color(0xFF1E1E1E),
    elevation: UIConstants.elevationS,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusL),
    ),
    margin: const EdgeInsets.all(UIConstants.spacingS),
  );

  // Button Themes - Modern minimal style
  static final ElevatedButtonThemeData elevatedButtonTheme =
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6B73FF), // Modern purple-blue
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFF9CA3AF),
          disabledForegroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Modern rounded corners
          ),
          elevation: 0, // Flat design
          shadowColor: Colors.transparent,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      );

  // Primary button with gradient (for important actions)
  static final ButtonStyle primaryGradientButtonStyle =
      ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: Colors.white,
        ),
      );

  // Golden accent button for important actions
  static final ButtonStyle goldenAccentButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: AppColors.accent, // Golden yellow
    foregroundColor: AppColors.textBody, // Dark text on golden
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    elevation: 6,
    shadowColor: AppColors.accent.withOpacity(0.3),
    textStyle: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
    ),
  );

  // Helper method to create gradient button decoration
  static BoxDecoration get primaryGradientDecoration => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary, // Deep forest green
        AppColors.primaryLight, // Light healing green
      ],
      stops: [0.0, 1.0],
    ),
    borderRadius: BorderRadius.all(Radius.circular(14)),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        offset: Offset(0, 4),
        blurRadius: 8,
        spreadRadius: 0,
      ),
    ],
  );

  static final TextButtonThemeData textButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: AppColors.primary,
      disabledForegroundColor: AppColors.textLight,
      padding: const EdgeInsets.symmetric(
        horizontal: UIConstants.spacingL,
        vertical: UIConstants.spacingM,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UIConstants.radiusM),
      ),
      textStyle: const TextStyle(
        fontSize: UIConstants.fontSizeS,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
      ),
    ),
  );

  static final OutlinedButtonThemeData outlinedButtonTheme =
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF6B73FF),
          disabledForegroundColor: const Color(0xFF9CA3AF),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: const BorderSide(color: Color(0xFF6B73FF), width: 1.5),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0,
          ),
        ),
      );

  // Input Decoration Theme
  static final InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: UIConstants.spacingM,
      vertical: UIConstants.spacingM,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: const BorderSide(color: AppColors.divider),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: const BorderSide(color: AppColors.divider),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: const BorderSide(color: AppColors.primary, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: const BorderSide(color: AppColors.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: const BorderSide(color: AppColors.error, width: 2),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
      borderSide: BorderSide(color: AppColors.divider.withOpacity(0.5)),
    ),
    labelStyle: const TextStyle(color: AppColors.textSecondary),
    hintStyle: const TextStyle(color: AppColors.textLight),
    errorStyle: const TextStyle(
      color: AppColors.error,
      fontSize: UIConstants.fontSizeXS,
    ),
    helperStyle: const TextStyle(
      color: AppColors.textSecondary,
      fontSize: UIConstants.fontSizeXS,
    ),
  );

  static final InputDecorationTheme darkInputDecorationTheme =
      InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF2A2A2A),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: UIConstants.spacingM,
          vertical: UIConstants.spacingM,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusM),
          borderSide: const BorderSide(color: Color(0xFF49454F)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusM),
          borderSide: const BorderSide(color: Color(0xFF49454F)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusM),
          borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(UIConstants.radiusM),
          borderSide: const BorderSide(color: Color(0xFFFFB4AB)),
        ),
        labelStyle: const TextStyle(color: Color(0xFFCAC4D0)),
        hintStyle: const TextStyle(color: Color(0xFF938F99)),
      );

  // Icon Theme
  static const IconThemeData iconTheme = IconThemeData(
    color: AppColors.primary,
    size: UIConstants.iconSizeM,
  );

  static const IconThemeData darkIconTheme = IconThemeData(
    color: AppColors.primaryLight,
    size: UIConstants.iconSizeM,
  );

  // Divider Theme
  static const DividerThemeData dividerTheme = DividerThemeData(
    color: AppColors.divider,
    thickness: 1,
    space: UIConstants.spacingM,
  );

  static const DividerThemeData darkDividerTheme = DividerThemeData(
    color: Color(0xFF49454F),
    thickness: 1,
    space: UIConstants.spacingM,
  );

  // FloatingActionButton Theme
  static const FloatingActionButtonThemeData floatingActionButtonTheme =
      FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: UIConstants.elevationM,
        focusElevation: UIConstants.elevationL,
        hoverElevation: UIConstants.elevationL,
        highlightElevation: UIConstants.elevationL,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(UIConstants.radiusXL)),
        ),
      );

  // Bottom Navigation Bar Theme
  static const BottomNavigationBarThemeData bottomNavigationBarTheme =
      BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textLight,
        elevation: UIConstants.elevationM,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(
          fontSize: UIConstants.fontSizeXS,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: UIConstants.fontSizeXS,
          fontWeight: FontWeight.w400,
        ),
      );

  static const BottomNavigationBarThemeData darkBottomNavigationBarTheme =
      BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF1E1E1E),
        selectedItemColor: AppColors.primaryLight,
        unselectedItemColor: Color(0xFF938F99),
        elevation: UIConstants.elevationM,
        type: BottomNavigationBarType.fixed,
      );

  // Chip Theme
  static final ChipThemeData chipTheme = ChipThemeData(
    backgroundColor: AppColors.cardBackground,
    brightness: Brightness.light,
    deleteIconColor: AppColors.textSecondary,
    disabledColor: AppColors.textLight.withOpacity(0.12),
    labelPadding: const EdgeInsets.symmetric(horizontal: UIConstants.spacingS),
    labelStyle: const TextStyle(
      color: AppColors.textPrimary,
      fontSize: UIConstants.fontSizeS,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: UIConstants.spacingM,
      vertical: UIConstants.spacingS,
    ),
    secondaryLabelStyle: const TextStyle(
      color: AppColors.textSecondary,
      fontSize: UIConstants.fontSizeS,
    ),
    secondarySelectedColor: AppColors.primary.withOpacity(0.12),
    selectedColor: AppColors.primary.withOpacity(0.12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusS),
    ),
  );

  static final ChipThemeData darkChipTheme = ChipThemeData(
    backgroundColor: const Color(0xFF2A2A2A),
    brightness: Brightness.dark,
    deleteIconColor: const Color(0xFFCAC4D0),
    disabledColor: const Color(0xFF938F99).withOpacity(0.12),
    labelStyle: const TextStyle(
      color: Colors.white,
      fontSize: UIConstants.fontSizeS,
    ),
    padding: const EdgeInsets.symmetric(
      horizontal: UIConstants.spacingM,
      vertical: UIConstants.spacingS,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusS),
    ),
  );

  // Dialog Theme
  static final DialogThemeData dialogTheme = DialogThemeData(
    backgroundColor: AppColors.surface,
    elevation: UIConstants.elevationL,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusL),
    ),
    titleTextStyle: const TextStyle(
      fontSize: UIConstants.fontSizeL,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    contentTextStyle: const TextStyle(
      fontSize: UIConstants.fontSizeM,
      color: AppColors.textSecondary,
    ),
  );

  static final DialogThemeData darkDialogTheme = DialogThemeData(
    backgroundColor: const Color(0xFF2A2A2A),
    elevation: UIConstants.elevationL,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusL),
    ),
    titleTextStyle: const TextStyle(
      fontSize: UIConstants.fontSizeL,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    contentTextStyle: const TextStyle(
      fontSize: UIConstants.fontSizeM,
      color: Color(0xFFCAC4D0),
    ),
  );

  // SnackBar Theme - Background in green with white text
  static final SnackBarThemeData snackBarTheme = SnackBarThemeData(
    backgroundColor: AppColors.primary, // Green background
    contentTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    behavior: SnackBarBehavior.floating,
    elevation: 6,
    actionTextColor: AppColors.accent, // Golden accent for actions
  );

  static final SnackBarThemeData darkSnackBarTheme = SnackBarThemeData(
    backgroundColor: const Color(0xFF323232),
    contentTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: UIConstants.fontSizeS,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusM),
    ),
    behavior: SnackBarBehavior.floating,
    elevation: UIConstants.elevationM,
  );

  // TabBar Theme
  static const TabBarThemeData tabBarTheme = TabBarThemeData(
    labelColor: AppColors.primary,
    unselectedLabelColor: AppColors.textSecondary,
    indicator: UnderlineTabIndicator(
      borderSide: BorderSide(color: AppColors.primary, width: 2),
    ),
    labelStyle: TextStyle(
      fontSize: UIConstants.fontSizeS,
      fontWeight: FontWeight.w600,
    ),
    unselectedLabelStyle: TextStyle(
      fontSize: UIConstants.fontSizeS,
      fontWeight: FontWeight.w400,
    ),
  );

  static const TabBarThemeData darkTabBarTheme = TabBarThemeData(
    labelColor: AppColors.primaryLight,
    unselectedLabelColor: Color(0xFFCAC4D0),
    indicator: UnderlineTabIndicator(
      borderSide: BorderSide(color: AppColors.primaryLight, width: 2),
    ),
  );

  // Switch Theme
  static final SwitchThemeData switchTheme = SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary;
      }
      return AppColors.textLight;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary.withOpacity(0.5);
      }
      return AppColors.divider;
    }),
  );

  // Checkbox Theme
  static final CheckboxThemeData checkboxTheme = CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary;
      }
      return Colors.transparent;
    }),
    checkColor: WidgetStateProperty.all(Colors.white),
    side: const BorderSide(color: AppColors.divider, width: 2),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(UIConstants.radiusS),
    ),
  );

  // Radio Theme
  static final RadioThemeData radioTheme = RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return AppColors.primary;
      }
      return AppColors.divider;
    }),
  );

  // Slider Theme
  static final SliderThemeData sliderTheme = SliderThemeData(
    activeTrackColor: AppColors.primary,
    inactiveTrackColor: AppColors.divider,
    thumbColor: AppColors.primary,
    overlayColor: AppColors.primary.withOpacity(0.12),
    valueIndicatorColor: AppColors.primary,
    valueIndicatorTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: UIConstants.fontSizeXS,
    ),
  );

  // Progress Indicator Theme
  static const ProgressIndicatorThemeData progressIndicatorTheme =
      ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.divider,
        circularTrackColor: AppColors.divider,
      );

  // ListTile Theme
  static const ListTileThemeData listTileTheme = ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: UIConstants.spacingM,
      vertical: UIConstants.spacingS,
    ),
    iconColor: AppColors.primary,
    textColor: AppColors.textPrimary,
    titleTextStyle: TextStyle(
      fontSize: UIConstants.fontSizeM,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
    ),
    subtitleTextStyle: TextStyle(
      fontSize: UIConstants.fontSizeS,
      color: AppColors.textSecondary,
    ),
  );

  static const ListTileThemeData darkListTileTheme = ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: UIConstants.spacingM,
      vertical: UIConstants.spacingS,
    ),
    iconColor: AppColors.primaryLight,
    textColor: Colors.white,
  );

  // ExpansionTile Theme
  static const ExpansionTileThemeData expansionTileTheme =
      ExpansionTileThemeData(
        backgroundColor: AppColors.cardBackground,
        collapsedBackgroundColor: AppColors.surface,
        iconColor: AppColors.primary,
        collapsedIconColor: AppColors.textSecondary,
        textColor: AppColors.textPrimary,
        collapsedTextColor: AppColors.textPrimary,
      );

  static const ExpansionTileThemeData darkExpansionTileTheme =
      ExpansionTileThemeData(
        backgroundColor: Color(0xFF2A2A2A),
        collapsedBackgroundColor: Color(0xFF1E1E1E),
        iconColor: AppColors.primaryLight,
        collapsedIconColor: Color(0xFFCAC4D0),
        textColor: Colors.white,
        collapsedTextColor: Colors.white,
      );
}
