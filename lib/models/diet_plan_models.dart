// Diet Plan Models for Ayurvarta App
// Handles API integration with https://babayogi.vercel.app/generate-diet-plan

class DietPlanRequest {
  final UserProfile profile;
  final HealthInfo health;
  final DietPreferences dietPreferences;
  final Environment environment;
  final Goals goals;

  DietPlanRequest({
    required this.profile,
    required this.health,
    required this.dietPreferences,
    required this.environment,
    required this.goals,
  });

  Map<String, dynamic> toJson() {
    return {
      'profile': profile.toJson(),
      'health': health.toJson(),
      'dietPreferences': dietPreferences.toJson(),
      'environment': environment.toJson(),
      'goals': goals.toJson(),
    };
  }
}

class UserProfile {
  final DoshaValues prakriti;
  final DoshaValues vikriti;

  UserProfile({
    required this.prakriti,
    required this.vikriti,
  });

  Map<String, dynamic> toJson() {
    return {
      'prakriti': prakriti.toJson(),
      'vikriti': vikriti.toJson(),
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      prakriti: DoshaValues.fromJson(json['prakriti']),
      vikriti: DoshaValues.fromJson(json['vikriti']),
    );
  }
}

class DoshaValues {
  final int vata;
  final int pitta;
  final int kapha;

  DoshaValues({
    required this.vata,
    required this.pitta,
    required this.kapha,
  });

  Map<String, dynamic> toJson() {
    return {
      'vata': vata,
      'pitta': pitta,
      'kapha': kapha,
    };
  }

  factory DoshaValues.fromJson(Map<String, dynamic> json) {
    return DoshaValues(
      vata: json['vata'] ?? 0,
      pitta: json['pitta'] ?? 0,
      kapha: json['kapha'] ?? 0,
    );
  }

  String get dominantDosha {
    if (vata >= pitta && vata >= kapha) return 'Vata';
    if (pitta >= kapha) return 'Pitta';
    return 'Kapha';
  }
}

class HealthInfo {
  final String agni; // weak, moderate, strong
  final String ama; // low, moderate, high

  HealthInfo({
    required this.agni,
    required this.ama,
  });

  Map<String, dynamic> toJson() {
    return {
      'agni': agni,
      'ama': ama,
    };
  }

  factory HealthInfo.fromJson(Map<String, dynamic> json) {
    return HealthInfo(
      agni: json['agni'] ?? 'moderate',
      ama: json['ama'] ?? 'moderate',
    );
  }
}

class DietPreferences {
  final String dietType; // vegetarian, vegan, non-vegetarian
  final List<String> allergies;
  final List<String> cuisine;

  DietPreferences({
    required this.dietType,
    required this.allergies,
    required this.cuisine,
  });

  Map<String, dynamic> toJson() {
    return {
      'dietType': dietType,
      'allergies': allergies,
      'cuisine': cuisine,
    };
  }

  factory DietPreferences.fromJson(Map<String, dynamic> json) {
    return DietPreferences(
      dietType: json['dietType'] ?? 'vegetarian',
      allergies: List<String>.from(json['allergies'] ?? []),
      cuisine: List<String>.from(json['cuisine'] ?? []),
    );
  }
}

class Environment {
  final String season; // spring, summer, monsoon, autumn, winter

  Environment({
    required this.season,
  });

  Map<String, dynamic> toJson() {
    return {
      'season': season,
    };
  }

  factory Environment.fromJson(Map<String, dynamic> json) {
    return Environment(
      season: json['season'] ?? 'winter',
    );
  }
}

class Goals {
  final String primaryGoal;

  Goals({
    required this.primaryGoal,
  });

  Map<String, dynamic> toJson() {
    return {
      'primaryGoal': primaryGoal,
    };
  }

  factory Goals.fromJson(Map<String, dynamic> json) {
    return Goals(
      primaryGoal: json['primaryGoal'] ?? 'Improve overall health',
    );
  }
}

// Response Models

class DietPlanResponse {
  final UserProfileResponse userProfile;
  final FoodGuidelines foodGuidelines;
  final NutrientGuidelines nutrientGuidelines;
  final MealTiming mealTiming;
  final PortionGuidelines portionGuidelines;
  final LifestyleRecommendations lifestyleRecommendations;
  final List<DoshaAlert> doshaAlerts;
  final FlexibilityOptions flexibilityOptions;

  DietPlanResponse({
    required this.userProfile,
    required this.foodGuidelines,
    required this.nutrientGuidelines,
    required this.mealTiming,
    required this.portionGuidelines,
    required this.lifestyleRecommendations,
    required this.doshaAlerts,
    required this.flexibilityOptions,
  });

  factory DietPlanResponse.fromJson(Map<String, dynamic> json) {
    return DietPlanResponse(
      userProfile: UserProfileResponse.fromJson(json['user_profile']),
      foodGuidelines: FoodGuidelines.fromJson(json['food_guidelines']),
      nutrientGuidelines: NutrientGuidelines.fromJson(json['nutrient_guidelines']),
      mealTiming: MealTiming.fromJson(json['meal_timing']),
      portionGuidelines: PortionGuidelines.fromJson(json['portion_guidelines']),
      lifestyleRecommendations: LifestyleRecommendations.fromJson(json['lifestyle_recommendations']),
      doshaAlerts: (json['dosha_alerts'] as List).map((e) => DoshaAlert.fromJson(e)).toList(),
      flexibilityOptions: FlexibilityOptions.fromJson(json['flexibility_options']),
    );
  }
}

class UserProfileResponse {
  final String dosha;
  final List<String> secondaryDoshas;
  final List<String> allergies;
  final List<String> preferences;
  final List<String> cuisine;

  UserProfileResponse({
    required this.dosha,
    required this.secondaryDoshas,
    required this.allergies,
    required this.preferences,
    required this.cuisine,
  });

  factory UserProfileResponse.fromJson(Map<String, dynamic> json) {
    return UserProfileResponse(
      dosha: json['dosha'] ?? '',
      secondaryDoshas: List<String>.from(json['secondary_doshas'] ?? []),
      allergies: List<String>.from(json['allergies'] ?? []),
      preferences: List<String>.from(json['preferences'] ?? []),
      cuisine: List<String>.from(json['cuisine'] ?? []),
    );
  }
}

class FoodGuidelines {
  final FoodCategory grains;
  final FoodCategory vegetables;
  final FoodCategory fruits;
  final FoodCategory proteins;
  final FoodCategory dairy;
  final FoodCategory spices;
  final FoodCategory beverages;

  FoodGuidelines({
    required this.grains,
    required this.vegetables,
    required this.fruits,
    required this.proteins,
    required this.dairy,
    required this.spices,
    required this.beverages,
  });

  factory FoodGuidelines.fromJson(Map<String, dynamic> json) {
    return FoodGuidelines(
      grains: FoodCategory.fromJson(json['grains']),
      vegetables: FoodCategory.fromJson(json['vegetables']),
      fruits: FoodCategory.fromJson(json['fruits']),
      proteins: FoodCategory.fromJson(json['proteins']),
      dairy: FoodCategory.fromJson(json['dairy']),
      spices: FoodCategory.fromJson(json['spices']),
      beverages: FoodCategory.fromJson(json['beverages']),
    );
  }

  List<FoodCategory> get allCategories => [grains, vegetables, fruits, proteins, dairy, spices, beverages];
}

class FoodCategory {
  final String name;
  final List<String> canEat;
  final List<String> avoid;
  final String notes;

  FoodCategory({
    required this.name,
    required this.canEat,
    required this.avoid,
    required this.notes,
  });

  factory FoodCategory.fromJson(Map<String, dynamic> json) {
    return FoodCategory(
      name: _getCategoryName(json),
      canEat: List<String>.from(json['can_eat'] ?? json['can_use'] ?? json['can_drink'] ?? []),
      avoid: List<String>.from(json['avoid'] ?? []),
      notes: json['notes'] ?? '',
    );
  }

  static String _getCategoryName(Map<String, dynamic> json) {
    if (json.containsKey('can_use')) return 'Spices';
    if (json.containsKey('can_drink')) return 'Beverages';
    return 'Food';
  }
}

class NutrientGuidelines {
  final NutrientInfo carbohydrates;
  final NutrientInfo proteins;
  final NutrientInfo fats;
  final HydrationInfo hydration;

  NutrientGuidelines({
    required this.carbohydrates,
    required this.proteins,
    required this.fats,
    required this.hydration,
  });

  factory NutrientGuidelines.fromJson(Map<String, dynamic> json) {
    return NutrientGuidelines(
      carbohydrates: NutrientInfo.fromJson(json['carbohydrates']),
      proteins: NutrientInfo.fromJson(json['proteins']),
      fats: NutrientInfo.fromJson(json['fats']),
      hydration: HydrationInfo.fromJson(json['hydration']),
    );
  }
}

class NutrientInfo {
  final String suggestedRangePercent;
  final String notes;

  NutrientInfo({
    required this.suggestedRangePercent,
    required this.notes,
  });

  factory NutrientInfo.fromJson(Map<String, dynamic> json) {
    return NutrientInfo(
      suggestedRangePercent: json['suggested_range_percent'] ?? '',
      notes: json['notes'] ?? '',
    );
  }
}

class HydrationInfo {
  final String waterIntakeLiters;
  final String notes;

  HydrationInfo({
    required this.waterIntakeLiters,
    required this.notes,
  });

  factory HydrationInfo.fromJson(Map<String, dynamic> json) {
    return HydrationInfo(
      waterIntakeLiters: json['water_intake_liters'] ?? '2-3',
      notes: json['notes'] ?? '',
    );
  }
}

class MealTiming {
  final String breakfast;
  final String lunch;
  final String snack;
  final String dinner;
  final String notes;

  MealTiming({
    required this.breakfast,
    required this.lunch,
    required this.snack,
    required this.dinner,
    required this.notes,
  });

  factory MealTiming.fromJson(Map<String, dynamic> json) {
    return MealTiming(
      breakfast: json['breakfast'] ?? '',
      lunch: json['lunch'] ?? '',
      snack: json['snack'] ?? '',
      dinner: json['dinner'] ?? '',
      notes: json['notes'] ?? '',
    );
  }
}

class PortionGuidelines {
  final String grains;
  final String vegetables;
  final String fruits;
  final String proteins;
  final String fats;
  final String notes;

  PortionGuidelines({
    required this.grains,
    required this.vegetables,
    required this.fruits,
    required this.proteins,
    required this.fats,
    required this.notes,
  });

  factory PortionGuidelines.fromJson(Map<String, dynamic> json) {
    return PortionGuidelines(
      grains: json['grains'] ?? '',
      vegetables: json['vegetables'] ?? '',
      fruits: json['fruits'] ?? '',
      proteins: json['proteins'] ?? '',
      fats: json['fats'] ?? '',
      notes: json['notes'] ?? '',
    );
  }
}

class LifestyleRecommendations {
  final String exercise;
  final String sleep;
  final String mentalHealth;
  final String detox;

  LifestyleRecommendations({
    required this.exercise,
    required this.sleep,
    required this.mentalHealth,
    required this.detox,
  });

  factory LifestyleRecommendations.fromJson(Map<String, dynamic> json) {
    return LifestyleRecommendations(
      exercise: json['exercise'] ?? '',
      sleep: json['sleep'] ?? '',
      mentalHealth: json['mental_health'] ?? '',
      detox: json['detox'] ?? '',
    );
  }
}

class DoshaAlert {
  final String dosha;
  final String alert;

  DoshaAlert({
    required this.dosha,
    required this.alert,
  });

  factory DoshaAlert.fromJson(Map<String, dynamic> json) {
    return DoshaAlert(
      dosha: json['dosha'] ?? '',
      alert: json['alert'] ?? '',
    );
  }
}

class FlexibilityOptions {
  final String foodRotation;
  final String seasonalAdjustments;
  final String spiceVariations;

  FlexibilityOptions({
    required this.foodRotation,
    required this.seasonalAdjustments,
    required this.spiceVariations,
  });

  factory FlexibilityOptions.fromJson(Map<String, dynamic> json) {
    return FlexibilityOptions(
      foodRotation: json['food_rotation'] ?? '',
      seasonalAdjustments: json['seasonal_adjustments'] ?? '',
      spiceVariations: json['spice_variations'] ?? '',
    );
  }
}