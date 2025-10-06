// lib/services/assessment_service.dart

import '../models/assessment_models.dart';
import '../data/assessment_data.dart';

class AssessmentService {
  static List<AssessmentQuestion> getAssessmentQuestions() {
    return AssessmentData.getQuestions();
  }

  static Map<DoshaType, DoshaProfile> getDoshaProfiles() {
    return AssessmentData.getDoshaProfiles();
  }

  static DoshaResult calculateDoshaResult(List<AssessmentAnswer> answers) {
    // Initialize scores
    Map<DoshaType, int> totalScores = {
      DoshaType.vata: 0,
      DoshaType.pitta: 0,
      DoshaType.kapha: 0,
    };

    // Calculate total scores from all answers
    for (AssessmentAnswer answer in answers) {
      for (DoshaType dosha in DoshaType.values) {
        totalScores[dosha] =
            totalScores[dosha]! +
            (answer.selectedOption.doshaScores[dosha] ?? 0);
      }
    }

    // Calculate total points
    int totalPoints = totalScores.values.reduce((a, b) => a + b);

    // Calculate percentages
    Map<DoshaType, double> percentages = {};
    for (DoshaType dosha in DoshaType.values) {
      percentages[dosha] = totalPoints > 0
          ? (totalScores[dosha]! / totalPoints * 100)
          : 0.0;
    }

    // Determine primary dosha
    DoshaType primaryDosha = DoshaType.vata;
    int highestScore = totalScores[DoshaType.vata]!;

    for (DoshaType dosha in DoshaType.values) {
      if (totalScores[dosha]! > highestScore) {
        highestScore = totalScores[dosha]!;
        primaryDosha = dosha;
      }
    }

    return DoshaResult(
      primaryDosha: primaryDosha,
      percentages: percentages,
      rawScores: totalScores,
    );
  }

  static AssessmentResult createAssessmentResult(
    List<AssessmentAnswer> answers,
  ) {
    return AssessmentResult(
      doshaResult: calculateDoshaResult(answers),
      completedAt: DateTime.now(),
      answers: answers,
    );
  }

  static String getDoshaName(DoshaType dosha) {
    switch (dosha) {
      case DoshaType.vata:
        return 'Vata';
      case DoshaType.pitta:
        return 'Pitta';
      case DoshaType.kapha:
        return 'Kapha';
    }
  }

  static String getDoshaDescription(DoshaType dosha) {
    final profiles = getDoshaProfiles();
    return profiles[dosha]?.description ?? '';
  }

  static List<String> getDoshaRecommendations(
    DoshaType dosha, {
    bool dietary = true,
  }) {
    final profiles = getDoshaProfiles();
    if (dietary) {
      return profiles[dosha]?.dietaryRecommendations ?? [];
    } else {
      return profiles[dosha]?.lifestyleRecommendations ?? [];
    }
  }

  // Vikriti (Health Conditions) Methods
  static Map<HealthCategory, List<HealthCondition>> getHealthConditions() {
    return AssessmentData.getHealthConditions();
  }

  static String getHealthCategoryName(HealthCategory category) {
    return AssessmentData.getHealthCategoryName(category);
  }

  static VikritiResult calculateVikritiResult(List<VikritiAnswer> answers) {
    // Get all health conditions
    final allConditions = getHealthConditions();

    // Count selections by dosha
    Map<DoshaType, int> doshaImbalances = {
      DoshaType.vata: 0,
      DoshaType.pitta: 0,
      DoshaType.kapha: 0,
    };

    List<HealthCondition> selectedConditions = [];

    for (VikritiAnswer answer in answers) {
      final categoryConditions = allConditions[answer.category] ?? [];

      for (String conditionId in answer.selectedConditionIds) {
        final condition = categoryConditions.firstWhere(
          (c) => c.id == conditionId,
          orElse: () => HealthCondition(
            id: conditionId,
            name: 'Unknown Condition',
            category: answer.category,
            associatedDoshas: [],
          ),
        );

        selectedConditions.add(condition);

        for (DoshaType dosha in condition.associatedDoshas) {
          doshaImbalances[dosha] = doshaImbalances[dosha]! + 1;
        }
      }
    }

    // Determine primary imbalance
    DoshaType primaryImbalance = DoshaType.vata;
    int maxImbalance = doshaImbalances[DoshaType.vata]!;

    for (DoshaType dosha in DoshaType.values) {
      if (doshaImbalances[dosha]! > maxImbalance) {
        maxImbalance = doshaImbalances[dosha]!;
        primaryImbalance = dosha;
      }
    }

    // Generate basic recommendations
    List<String> recommendations = _generateVikritiRecommendations(
      primaryImbalance,
      selectedConditions,
    );

    return VikritiResult(
      doshaImbalanceScores: doshaImbalances,
      selectedConditions: selectedConditions,
      primaryImbalancedDosha: primaryImbalance,
      recommendations: recommendations,
    );
  }

  static List<String> _generateVikritiRecommendations(
    DoshaType primaryImbalance,
    List<HealthCondition> conditions,
  ) {
    List<String> recommendations = [];

    switch (primaryImbalance) {
      case DoshaType.vata:
        recommendations.addAll([
          'Focus on regular routines and warm, nourishing foods',
          'Practice calming activities like yoga and meditation',
          'Ensure adequate rest and sleep',
        ]);
        break;
      case DoshaType.pitta:
        recommendations.addAll([
          'Avoid excessive heat and spicy foods',
          'Practice cooling breathing exercises',
          'Maintain work-life balance to reduce stress',
        ]);
        break;
      case DoshaType.kapha:
        recommendations.addAll([
          'Increase physical activity and movement',
          'Choose warm, light, and spicy foods',
          'Maintain consistent daily routine',
        ]);
        break;
    }

    return recommendations;
  }

  static AssessmentResult createCompleteAssessmentResult(
    List<AssessmentAnswer> prakritAnswers,
    List<VikritiAnswer> vikritiAnswers,
  ) {
    return AssessmentResult(
      doshaResult: calculateDoshaResult(prakritAnswers),
      vikritiResult: calculateVikritiResult(vikritiAnswers),
      completedAt: DateTime.now(),
      answers: prakritAnswers,
    );
  }
}
