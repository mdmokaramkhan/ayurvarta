import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/diet_plan_models.dart';

class DietPlanService {
  static const String _baseUrl = 'https://babayogi.vercel.app';
  static const String _generateEndpoint = '/generate-diet-plan';
  static const String _dietPlanKey = 'cached_diet_plan';
  static const String _userProfileKey = 'user_diet_profile';
  
  static DietPlanService? _instance;
  
  DietPlanService._internal();
  
  static DietPlanService get instance {
    _instance ??= DietPlanService._internal();
    return _instance!;
  }

  /// Generate diet plan from API
  Future<DietPlanResponse?> generateDietPlan(DietPlanRequest request) async {
    try {
      log('Generating diet plan with request: ${jsonEncode(request.toJson())}');
      
      final response = await http.post(
        Uri.parse('$_baseUrl$_generateEndpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      log('Diet plan API response status: ${response.statusCode}');
      log('Diet plan API response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final dietPlan = DietPlanResponse.fromJson(jsonData);
        
        // Cache the diet plan
        await _cacheDietPlan(dietPlan);
        await _cacheUserProfile(request);
        
        return dietPlan;
      } else {
        log('Failed to generate diet plan: ${response.statusCode} - ${response.body}');
        return null;
      }
    } catch (e) {
      log('Error generating diet plan: $e');
      return null;
    }
  }

  /// Get cached diet plan
  Future<DietPlanResponse?> getCachedDietPlan() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dietPlanJson = prefs.getString(_dietPlanKey);
      
      if (dietPlanJson != null) {
        final jsonData = jsonDecode(dietPlanJson);
        return DietPlanResponse.fromJson(jsonData);
      }
      return null;
    } catch (e) {
      log('Error getting cached diet plan: $e');
      return null;
    }
  }

  /// Cache diet plan locally
  Future<void> _cacheDietPlan(DietPlanResponse dietPlan) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonData = _dietPlanResponseToJson(dietPlan);
      await prefs.setString(_dietPlanKey, jsonEncode(jsonData));
      log('Diet plan cached successfully');
    } catch (e) {
      log('Error caching diet plan: $e');
    }
  }

  /// Cache user profile for future use
  Future<void> _cacheUserProfile(DietPlanRequest request) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userProfileKey, jsonEncode(request.toJson()));
      log('User diet profile cached successfully');
    } catch (e) {
      log('Error caching user profile: $e');
    }
  }

  /// Get cached user profile
  Future<DietPlanRequest?> getCachedUserProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final profileJson = prefs.getString(_userProfileKey);
      
      if (profileJson != null) {
        final jsonData = jsonDecode(profileJson);
        return DietPlanRequest(
          profile: UserProfile.fromJson(jsonData['profile']),
          health: HealthInfo.fromJson(jsonData['health']),
          dietPreferences: DietPreferences.fromJson(jsonData['dietPreferences']),
          environment: Environment.fromJson(jsonData['environment']),
          goals: Goals.fromJson(jsonData['goals']),
        );
      }
      return null;
    } catch (e) {
      log('Error getting cached user profile: $e');
      return null;
    }
  }

  /// Update user profile and regenerate diet plan
  Future<DietPlanResponse?> updateProfile(DietPlanRequest request) async {
    return await generateDietPlan(request);
  }

  /// Clear cached data
  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_dietPlanKey);
      await prefs.remove(_userProfileKey);
      log('Diet plan cache cleared');
    } catch (e) {
      log('Error clearing cache: $e');
    }
  }

  /// Check if diet plan exists
  Future<bool> hasCachedDietPlan() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_dietPlanKey);
  }

  /// Get sample diet plan request (for demo purposes)
  DietPlanRequest getSampleRequest() {
    return DietPlanRequest(
      profile: UserProfile(
        prakriti: DoshaValues(vata: 7, pitta: 3, kapha: 2),
        vikriti: DoshaValues(vata: 7, pitta: 3, kapha: 2),
      ),
      health: HealthInfo(
        agni: 'weak',
        ama: 'moderate',
      ),
      dietPreferences: DietPreferences(
        dietType: 'vegetarian',
        allergies: ['Dairy'],
        cuisine: ['South Indian'],
      ),
      environment: Environment(
        season: 'winter',
      ),
      goals: Goals(
        primaryGoal: 'Improve digestion',
      ),
    );
  }

  /// Convert DietPlanResponse to JSON (helper method since it's not in the model)
  Map<String, dynamic> _dietPlanResponseToJson(DietPlanResponse dietPlan) {
    return {
      'user_profile': {
        'dosha': dietPlan.userProfile.dosha,
        'secondary_doshas': dietPlan.userProfile.secondaryDoshas,
        'allergies': dietPlan.userProfile.allergies,
        'preferences': dietPlan.userProfile.preferences,
        'cuisine': dietPlan.userProfile.cuisine,
      },
      'food_guidelines': {
        'grains': _foodCategoryToJson(dietPlan.foodGuidelines.grains),
        'vegetables': _foodCategoryToJson(dietPlan.foodGuidelines.vegetables),
        'fruits': _foodCategoryToJson(dietPlan.foodGuidelines.fruits),
        'proteins': _foodCategoryToJson(dietPlan.foodGuidelines.proteins),
        'dairy': _foodCategoryToJson(dietPlan.foodGuidelines.dairy),
        'spices': _foodCategoryToJson(dietPlan.foodGuidelines.spices),
        'beverages': _foodCategoryToJson(dietPlan.foodGuidelines.beverages),
      },
      'nutrient_guidelines': {
        'carbohydrates': {
          'suggested_range_percent': dietPlan.nutrientGuidelines.carbohydrates.suggestedRangePercent,
          'notes': dietPlan.nutrientGuidelines.carbohydrates.notes,
        },
        'proteins': {
          'suggested_range_percent': dietPlan.nutrientGuidelines.proteins.suggestedRangePercent,
          'notes': dietPlan.nutrientGuidelines.proteins.notes,
        },
        'fats': {
          'suggested_range_percent': dietPlan.nutrientGuidelines.fats.suggestedRangePercent,
          'notes': dietPlan.nutrientGuidelines.fats.notes,
        },
        'hydration': {
          'water_intake_liters': dietPlan.nutrientGuidelines.hydration.waterIntakeLiters,
          'notes': dietPlan.nutrientGuidelines.hydration.notes,
        },
      },
      'meal_timing': {
        'breakfast': dietPlan.mealTiming.breakfast,
        'lunch': dietPlan.mealTiming.lunch,
        'snack': dietPlan.mealTiming.snack,
        'dinner': dietPlan.mealTiming.dinner,
        'notes': dietPlan.mealTiming.notes,
      },
      'portion_guidelines': {
        'grains': dietPlan.portionGuidelines.grains,
        'vegetables': dietPlan.portionGuidelines.vegetables,
        'fruits': dietPlan.portionGuidelines.fruits,
        'proteins': dietPlan.portionGuidelines.proteins,
        'fats': dietPlan.portionGuidelines.fats,
        'notes': dietPlan.portionGuidelines.notes,
      },
      'lifestyle_recommendations': {
        'exercise': dietPlan.lifestyleRecommendations.exercise,
        'sleep': dietPlan.lifestyleRecommendations.sleep,
        'mental_health': dietPlan.lifestyleRecommendations.mentalHealth,
        'detox': dietPlan.lifestyleRecommendations.detox,
      },
      'dosha_alerts': dietPlan.doshaAlerts.map((alert) => {
        'dosha': alert.dosha,
        'alert': alert.alert,
      }).toList(),
      'flexibility_options': {
        'food_rotation': dietPlan.flexibilityOptions.foodRotation,
        'seasonal_adjustments': dietPlan.flexibilityOptions.seasonalAdjustments,
        'spice_variations': dietPlan.flexibilityOptions.spiceVariations,
      },
    };
  }

  Map<String, dynamic> _foodCategoryToJson(FoodCategory category) {
    final Map<String, dynamic> json = {
      'notes': category.notes,
    };

    // Handle different food category types
    if (category.name == 'Spices') {
      json['can_use'] = category.canEat;
    } else if (category.name == 'Beverages') {
      json['can_drink'] = category.canEat;
    } else {
      json['can_eat'] = category.canEat;
    }
    
    json['avoid'] = category.avoid;
    return json;
  }

  /// Get default seasons list
  static List<String> getSeasons() {
    return ['Spring', 'Summer', 'Monsoon', 'Autumn', 'Winter'];
  }

  /// Get default diet types
  static List<String> getDietTypes() {
    return ['Vegetarian', 'Vegan', 'Non-vegetarian'];
  }

  /// Get common allergies list
  static List<String> getCommonAllergies() {
    return [
      'Dairy',
      'Gluten',
      'Nuts',
      'Soy',
      'Eggs',
      'Shellfish',
      'Fish',
      'Sesame',
      'Mustard',
      'Celery'
    ];
  }

  /// Get cuisine options
  static List<String> getCuisineOptions() {
    return [
      'South Indian',
      'North Indian',
      'Bengali',
      'Gujarati',
      'Maharashtrian',
      'Punjabi',
      'Rajasthani',
      'Tamil',
      'Telugu',
      'Kannada',
      'Malayalam',
      'International'
    ];
  }

  /// Get common health goals
  static List<String> getHealthGoals() {
    return [
      'Improve digestion',
      'Weight management',
      'Increase energy',
      'Better sleep',
      'Reduce stress',
      'Boost immunity',
      'Detoxification',
      'Mental clarity',
      'Hormonal balance',
      'Joint health'
    ];
  }

  /// Get agni (digestive fire) options
  static List<String> getAgniOptions() {
    return ['Weak', 'Moderate', 'Strong'];
  }

  /// Get ama (toxins) options
  static List<String> getAmaOptions() {
    return ['Low', 'Moderate', 'High'];
  }
}