// lib/models/assessment_models.dart

enum DoshaType { vata, pitta, kapha }

enum QuestionCategory { physical, mental, lifestyle, digestion }

class AssessmentQuestion {
  final String id;
  final String question;
  final QuestionCategory category;
  final List<AssessmentOption> options;

  AssessmentQuestion({
    required this.id,
    required this.question,
    required this.category,
    required this.options,
  });
}

class AssessmentOption {
  final String text;
  final Map<DoshaType, int> doshaScores;

  AssessmentOption({required this.text, required this.doshaScores});
}

class AssessmentAnswer {
  final String questionId;
  final int selectedOptionIndex;
  final AssessmentOption selectedOption;

  AssessmentAnswer({
    required this.questionId,
    required this.selectedOptionIndex,
    required this.selectedOption,
  });
}

class DoshaResult {
  final DoshaType primaryDosha;
  final Map<DoshaType, double> percentages;
  final Map<DoshaType, int> rawScores;

  DoshaResult({
    required this.primaryDosha,
    required this.percentages,
    required this.rawScores,
  });
}

// Vikriti (Current Health Conditions) Models
enum HealthCategory {
  digestive,
  respiratory,
  neurological,
  musculoskeletal,
  skinHair,
  metabolic,
  cardiovascular,
  reproductive,
  liverKidney,
  autoimmune,
  entSensory,
  dentalOral,
  infectious,
}

class HealthCondition {
  final String id;
  final String name;
  final HealthCategory category;
  final List<DoshaType> associatedDoshas;
  final String description;

  HealthCondition({
    required this.id,
    required this.name,
    required this.category,
    required this.associatedDoshas,
    this.description = '',
  });
}

class VikritiAnswer {
  final HealthCategory category;
  final List<String> selectedConditionIds;

  VikritiAnswer({required this.category, required this.selectedConditionIds});
}

class VikritiResult {
  final Map<DoshaType, int> doshaImbalanceScores;
  final List<HealthCondition> selectedConditions;
  final DoshaType primaryImbalancedDosha;
  final List<String> recommendations;

  VikritiResult({
    required this.doshaImbalanceScores,
    required this.selectedConditions,
    required this.primaryImbalancedDosha,
    required this.recommendations,
  });
}

class AssessmentResult {
  final DoshaResult doshaResult;
  final DateTime completedAt;
  final List<AssessmentAnswer> answers;
  final VikritiResult? vikritiResult;

  AssessmentResult({
    required this.doshaResult,
    required this.completedAt,
    required this.answers,
    this.vikritiResult,
  });
}

// Dosha characteristics and recommendations
class DoshaProfile {
  final DoshaType dosha;
  final String name;
  final String description;
  final List<String> physicalCharacteristics;
  final List<String> mentalCharacteristics;
  final List<String> dietaryRecommendations;
  final List<String> lifestyleRecommendations;

  DoshaProfile({
    required this.dosha,
    required this.name,
    required this.description,
    required this.physicalCharacteristics,
    required this.mentalCharacteristics,
    required this.dietaryRecommendations,
    required this.lifestyleRecommendations,
  });
}
