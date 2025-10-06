// lib/theme/theme_extensions.dart

import 'dart:ui';
import 'package:flutter/material.dart';
import '../utils/constants.dart';

// Modern Design Theme Extension
@immutable
class ModernThemeExtension extends ThemeExtension<ModernThemeExtension> {
  const ModernThemeExtension({
    required this.cardDecoration,
    required this.primaryCardDecoration,
    required this.shadowSmall,
    required this.shadowMedium,
    required this.shadowLarge,
    required this.primaryGradient,
    required this.successGradient,
    required this.appBarGradient,
    required this.spacing,
    required this.radius,
  });

  final BoxDecoration cardDecoration;
  final BoxDecoration primaryCardDecoration;
  final List<BoxShadow> shadowSmall;
  final List<BoxShadow> shadowMedium;
  final List<BoxShadow> shadowLarge;
  final LinearGradient primaryGradient;
  final LinearGradient successGradient;
  final LinearGradient appBarGradient;
  final ModernSpacing spacing;
  final ModernRadius radius;

  @override
  ModernThemeExtension copyWith({
    BoxDecoration? cardDecoration,
    BoxDecoration? primaryCardDecoration,
    List<BoxShadow>? shadowSmall,
    List<BoxShadow>? shadowMedium,
    List<BoxShadow>? shadowLarge,
    LinearGradient? primaryGradient,
    LinearGradient? successGradient,
    LinearGradient? appBarGradient,
    ModernSpacing? spacing,
    ModernRadius? radius,
  }) {
    return ModernThemeExtension(
      cardDecoration: cardDecoration ?? this.cardDecoration,
      primaryCardDecoration:
          primaryCardDecoration ?? this.primaryCardDecoration,
      shadowSmall: shadowSmall ?? this.shadowSmall,
      shadowMedium: shadowMedium ?? this.shadowMedium,
      shadowLarge: shadowLarge ?? this.shadowLarge,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      successGradient: successGradient ?? this.successGradient,
      appBarGradient: appBarGradient ?? this.appBarGradient,
      spacing: spacing ?? this.spacing,
      radius: radius ?? this.radius,
    );
  }

  @override
  ModernThemeExtension lerp(
    ThemeExtension<ModernThemeExtension>? other,
    double t,
  ) {
    if (other is! ModernThemeExtension) {
      return this;
    }
    return ModernThemeExtension(
      cardDecoration:
          BoxDecoration.lerp(cardDecoration, other.cardDecoration, t) ??
          cardDecoration,
      primaryCardDecoration:
          BoxDecoration.lerp(
            primaryCardDecoration,
            other.primaryCardDecoration,
            t,
          ) ??
          primaryCardDecoration,
      shadowSmall: shadowSmall,
      shadowMedium: shadowMedium,
      shadowLarge: shadowLarge,
      primaryGradient:
          LinearGradient.lerp(primaryGradient, other.primaryGradient, t) ??
          primaryGradient,
      successGradient:
          LinearGradient.lerp(successGradient, other.successGradient, t) ??
          successGradient,
      appBarGradient:
          LinearGradient.lerp(appBarGradient, other.appBarGradient, t) ??
          appBarGradient,
      spacing: spacing,
      radius: radius,
    );
  }

  static ModernThemeExtension get light => const ModernThemeExtension(
    cardDecoration: BoxDecoration(
      color: AppColors.background, // Cream/beige background instead of white
      borderRadius: BorderRadius.all(Radius.circular(20)),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.05),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    primaryCardDecoration: BoxDecoration(
      color: AppColors.background, // Cream/beige background instead of white
      borderRadius: BorderRadius.all(Radius.circular(20)),
      border: Border.fromBorderSide(
        BorderSide(color: AppColors.modernPrimary, width: 2),
      ),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.08),
          blurRadius: 15,
          offset: Offset(0, 6),
        ),
      ],
    ),
    shadowSmall: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.04),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
    ],
    shadowMedium: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.05),
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
    shadowLarge: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.08),
        blurRadius: 15,
        offset: Offset(0, 6),
      ),
    ],
    primaryGradient: LinearGradient(
      colors: [AppColors.primary, AppColors.primaryDark], // --primary-green to --deep-green
    ),
    successGradient: LinearGradient(
      colors: [AppColors.success, AppColors.green700], // Green gradient
    ),
    appBarGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.appBarGradientStart, AppColors.appBarGradientEnd], // Dark cream/beige gradient
    ),
    spacing: ModernSpacing(),
    radius: ModernRadius(),
  );

  static ModernThemeExtension get dark => const ModernThemeExtension(
    cardDecoration: BoxDecoration(
      color: Color(0xFF1E1E1E),
      borderRadius: BorderRadius.all(Radius.circular(20)),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.2),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    primaryCardDecoration: BoxDecoration(
      color: Color(0xFF2A2A2A),
      borderRadius: BorderRadius.all(Radius.circular(20)),
      border: Border.fromBorderSide(
        BorderSide(color: AppColors.modernPrimary, width: 2),
      ),
      boxShadow: [
        BoxShadow(
          color: Color.fromRGBO(0, 0, 0, 0.3),
          blurRadius: 15,
          offset: Offset(0, 6),
        ),
      ],
    ),
    shadowSmall: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.1),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
    ],
    shadowMedium: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.15),
        blurRadius: 10,
        offset: Offset(0, 4),
      ),
    ],
    shadowLarge: [
      BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.25),
        blurRadius: 15,
        offset: Offset(0, 6),
      ),
    ],
    primaryGradient: LinearGradient(
      colors: [AppColors.primary, AppColors.primaryDark], // --primary-green to --deep-green
    ),
    successGradient: LinearGradient(
      colors: [AppColors.success, AppColors.green700], // Green gradient
    ),
    appBarGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.appBarGradientDark, Color(0xFF2A2A2A)], // Dark beige to dark gray for dark theme
    ),
    spacing: ModernSpacing(),
    radius: ModernRadius(),
  );
}

class ModernSpacing {
  const ModernSpacing();

  double get xs => ModernDesign.spacing4;
  double get sm => ModernDesign.spacing8;
  double get md => ModernDesign.spacing16;
  double get lg => ModernDesign.spacing24;
  double get xl => ModernDesign.spacing32;
}

class ModernRadius {
  const ModernRadius();

  double get sm => ModernDesign.radius8;
  double get md => ModernDesign.radius16;
  double get lg => ModernDesign.radius20;
}

// Custom theme extension for Ayurveda-specific properties
@immutable
class AyurvedaThemeExtension extends ThemeExtension<AyurvedaThemeExtension> {
  const AyurvedaThemeExtension({
    required this.vataColor,
    required this.pittaColor,
    required this.kaphaColor,
    required this.doshaCardColors,
    required this.nutritionColors,
    required this.mealTimeColors,
  });

  final Color vataColor;
  final Color pittaColor;
  final Color kaphaColor;
  final Map<String, Color> doshaCardColors;
  final Map<String, Color> nutritionColors;
  final Map<String, Color> mealTimeColors;

  @override
  AyurvedaThemeExtension copyWith({
    Color? vataColor,
    Color? pittaColor,
    Color? kaphaColor,
    Map<String, Color>? doshaCardColors,
    Map<String, Color>? nutritionColors,
    Map<String, Color>? mealTimeColors,
  }) {
    return AyurvedaThemeExtension(
      vataColor: vataColor ?? this.vataColor,
      pittaColor: pittaColor ?? this.pittaColor,
      kaphaColor: kaphaColor ?? this.kaphaColor,
      doshaCardColors: doshaCardColors ?? this.doshaCardColors,
      nutritionColors: nutritionColors ?? this.nutritionColors,
      mealTimeColors: mealTimeColors ?? this.mealTimeColors,
    );
  }

  @override
  AyurvedaThemeExtension lerp(
    ThemeExtension<AyurvedaThemeExtension>? other,
    double t,
  ) {
    if (other is! AyurvedaThemeExtension) {
      return this;
    }

    return AyurvedaThemeExtension(
      vataColor: Color.lerp(vataColor, other.vataColor, t)!,
      pittaColor: Color.lerp(pittaColor, other.pittaColor, t)!,
      kaphaColor: Color.lerp(kaphaColor, other.kaphaColor, t)!,
      doshaCardColors: _lerpColorMap(doshaCardColors, other.doshaCardColors, t),
      nutritionColors: _lerpColorMap(nutritionColors, other.nutritionColors, t),
      mealTimeColors: _lerpColorMap(mealTimeColors, other.mealTimeColors, t),
    );
  }

  Map<String, Color> _lerpColorMap(
    Map<String, Color> a,
    Map<String, Color> b,
    double t,
  ) {
    final result = <String, Color>{};
    final keys = {...a.keys, ...b.keys};

    for (final key in keys) {
      final colorA = a[key] ?? Colors.transparent;
      final colorB = b[key] ?? Colors.transparent;
      result[key] = Color.lerp(colorA, colorB, t)!;
    }

    return result;
  }

  // Light theme extension
  static const AyurvedaThemeExtension light = AyurvedaThemeExtension(
    vataColor: AppColors.vata,
    pittaColor: AppColors.pitta,
    kaphaColor: AppColors.kapha,
    doshaCardColors: {
      'vata': AppColors.vata,
      'pitta': AppColors.pitta,
      'kapha': AppColors.kapha,
    },
    nutritionColors: {
      'protein': AppColors.proteins, // --accent-teal
      'carbs': AppColors.grains, // --accent-yellow
      'fat': AppColors.dairy, // --primary-green
      'fiber': AppColors.vegetables, // --primary-green
      'calories': AppColors.fruits, // --secondary-orange
    },
    mealTimeColors: {
      'breakfast': Color(0xFFFFE082),
      'lunch': Color(0xFFFFAB40),
      'dinner': Color(0xFF8C9EFF),
      'snack': Color(0xFFC8E6C9),
    },
  );

  // Dark theme extension
  static const AyurvedaThemeExtension dark = AyurvedaThemeExtension(
    vataColor: Color(0xFFBBA9E0),
    pittaColor: Color(0xFFFFB4AB),
    kaphaColor: Color(0xFF9ACBFA),
    doshaCardColors: {
      'vata': Color(0xFFBBA9E0),
      'pitta': Color(0xFFFFB4AB),
      'kapha': Color(0xFF9ACBFA),
    },
    nutritionColors: {
      'protein': Color(0xFFD1C4E9),
      'carbs': Color(0xFFFFF3E0),
      'fat': Color(0xFFE1F5FE),
      'fiber': Color(0xFFE8F5E8),
      'calories': Color(0xFFFFE0B2),
    },
    mealTimeColors: {
      'breakfast': Color(0xFFFFF59D),
      'lunch': Color(0xFFFFCC02),
      'dinner': Color(0xFF9FA8DA),
      'snack': Color(0xFFA5D6A7),
    },
  );
}

// Custom theme extension for spacing and dimensions
@immutable
class SpacingThemeExtension extends ThemeExtension<SpacingThemeExtension> {
  const SpacingThemeExtension({
    required this.cardPadding,
    required this.screenPadding,
    required this.sectionSpacing,
    required this.itemSpacing,
    required this.iconButtonSize,
    required this.avatarSize,
  });

  final EdgeInsets cardPadding;
  final EdgeInsets screenPadding;
  final double sectionSpacing;
  final double itemSpacing;
  final double iconButtonSize;
  final double avatarSize;

  @override
  SpacingThemeExtension copyWith({
    EdgeInsets? cardPadding,
    EdgeInsets? screenPadding,
    double? sectionSpacing,
    double? itemSpacing,
    double? iconButtonSize,
    double? avatarSize,
  }) {
    return SpacingThemeExtension(
      cardPadding: cardPadding ?? this.cardPadding,
      screenPadding: screenPadding ?? this.screenPadding,
      sectionSpacing: sectionSpacing ?? this.sectionSpacing,
      itemSpacing: itemSpacing ?? this.itemSpacing,
      iconButtonSize: iconButtonSize ?? this.iconButtonSize,
      avatarSize: avatarSize ?? this.avatarSize,
    );
  }

  @override
  SpacingThemeExtension lerp(
    ThemeExtension<SpacingThemeExtension>? other,
    double t,
  ) {
    if (other is! SpacingThemeExtension) {
      return this;
    }

    return SpacingThemeExtension(
      cardPadding: EdgeInsets.lerp(cardPadding, other.cardPadding, t)!,
      screenPadding: EdgeInsets.lerp(screenPadding, other.screenPadding, t)!,
      sectionSpacing: lerpDouble(sectionSpacing, other.sectionSpacing, t)!,
      itemSpacing: lerpDouble(itemSpacing, other.itemSpacing, t)!,
      iconButtonSize: lerpDouble(iconButtonSize, other.iconButtonSize, t)!,
      avatarSize: lerpDouble(avatarSize, other.avatarSize, t)!,
    );
  }

  static const SpacingThemeExtension standard = SpacingThemeExtension(
    cardPadding: EdgeInsets.all(UIConstants.spacingL),
    screenPadding: EdgeInsets.all(UIConstants.spacingM),
    sectionSpacing: UIConstants.spacingL,
    itemSpacing: UIConstants.spacingM,
    iconButtonSize: UIConstants.iconSizeL,
    avatarSize: 48.0,
  );
}

// Helper function to get theme extensions
extension ThemeExtensions on ThemeData {
  AyurvedaThemeExtension get ayurveda =>
      extension<AyurvedaThemeExtension>() ?? AyurvedaThemeExtension.light;

  SpacingThemeExtension get spacing =>
      extension<SpacingThemeExtension>() ?? SpacingThemeExtension.standard;
}
