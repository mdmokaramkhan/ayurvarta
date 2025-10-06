// lib/data/assessment_data.dart

import '../models/assessment_models.dart';

class AssessmentData {
  static List<AssessmentQuestion> getQuestions() {
    return [
      // Q1: Body Frame
      AssessmentQuestion(
        id: 'body_frame',
        question: 'What best describes your body frame?',
        category: QuestionCategory.physical,
        options: [
          AssessmentOption(
            text: 'Lean, light, low body weight, thin bones',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Medium build, muscular, strong metabolism',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Broad, heavy, solid body structure',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q2: Skin Type
      AssessmentQuestion(
        id: 'skin_type',
        question: 'How is your skin usually?',
        category: QuestionCategory.physical,
        options: [
          AssessmentOption(
            text: 'Dry, rough, cool, prone to cracks',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Warm, soft, reddish, prone to acne/rashes',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Smooth, oily, pale, thick',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q3: Appetite and Digestion
      AssessmentQuestion(
        id: 'appetite_digestion',
        question: 'How is your appetite and digestion?',
        category: QuestionCategory.digestion,
        options: [
          AssessmentOption(
            text: 'Irregular, variable hunger, sometimes bloating',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Strong hunger, feels hungry often, may get acidity',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Slow digestion, heavy feeling after meals',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q4: Sleep Pattern
      AssessmentQuestion(
        id: 'sleep_pattern',
        question: 'How do you usually sleep?',
        category: QuestionCategory.mental,
        options: [
          AssessmentOption(
            text: 'Light sleeper, disturbed, may struggle with insomnia',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Moderate sleep, can wake up easily',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Deep, heavy, long sleep, difficulty waking up',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q5: Stress Response
      AssessmentQuestion(
        id: 'stress_response',
        question: 'How do you respond to stress?',
        category: QuestionCategory.mental,
        options: [
          AssessmentOption(
            text: 'Worry, anxiety, overthinking',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Irritability, anger, impatience',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Calm, slow to react, passive',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q6: Energy Pattern
      AssessmentQuestion(
        id: 'energy_pattern',
        question: 'What is your energy pattern?',
        category: QuestionCategory.lifestyle,
        options: [
          AssessmentOption(
            text: 'Quick bursts of energy, but tire easily',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Consistent, strong, can overexert',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Steady, long-lasting, but slow to start',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),

      // Q7: Personality
      AssessmentQuestion(
        id: 'personality',
        question: 'How would others describe your personality?',
        category: QuestionCategory.lifestyle,
        options: [
          AssessmentOption(
            text: 'Creative, artistic, enthusiastic, sensitive',
            doshaScores: {
              DoshaType.vata: 3,
              DoshaType.pitta: 0,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Intelligent, logical, ambitious, outspoken',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 3,
              DoshaType.kapha: 0,
            },
          ),
          AssessmentOption(
            text: 'Patient, generous, calm, grounded',
            doshaScores: {
              DoshaType.vata: 0,
              DoshaType.pitta: 0,
              DoshaType.kapha: 3,
            },
          ),
        ],
      ),
    ];
  }

  // Vikriti (Current Health Conditions) Data
  static Map<HealthCategory, List<HealthCondition>> getHealthConditions() {
    return {
      HealthCategory.digestive: [
        HealthCondition(
          id: 'gerd',
          name: 'GERD (acid reflux)',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'hyperacidity',
          name: 'Hyperacidity',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'gastritis',
          name: 'Gastritis',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'peptic_ulcers',
          name: 'Peptic ulcers',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'dyspepsia',
          name: 'Dyspepsia',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'constipation',
          name: 'Constipation',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'diarrhea',
          name: 'Diarrhea',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'ibs',
          name: 'Irritable bowel syndrome (IBS)',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'ibd',
          name: 'Inflammatory bowel disease (IBD)',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'malabsorption',
          name: 'Malabsorption',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'celiac_disease',
          name: 'Celiac disease',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'gallstones',
          name: 'Gallstones',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'cholecystitis',
          name: 'Cholecystitis',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'pancreatitis',
          name: 'Pancreatitis',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'fatty_liver',
          name: 'Fatty liver (NAFLD)',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'hemorrhoids',
          name: 'Hemorrhoids',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'diverticulitis',
          name: 'Diverticulitis',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'gastroenteritis',
          name: 'Gastroenteritis',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'nausea',
          name: 'Nausea',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'digestive_sluggishness',
          name: 'Digestive sluggishness',
          category: HealthCategory.digestive,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.respiratory: [
        HealthCondition(
          id: 'common_cold',
          name: 'Common cold',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'allergic_rhinitis',
          name: 'Allergic rhinitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'sinusitis',
          name: 'Sinusitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'chronic_rhinitis',
          name: 'Chronic rhinitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'pharyngitis',
          name: 'Pharyngitis/tonsillitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'acute_bronchitis',
          name: 'Acute bronchitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'chronic_bronchitis',
          name: 'Chronic bronchitis',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'asthma',
          name: 'Asthma',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'copd',
          name: 'COPD',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'emphysema',
          name: 'Emphysema',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'pneumonia',
          name: 'Pneumonia',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'sleep_apnea',
          name: 'Sleep apnea',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'chronic_cough',
          name: 'Chronic cough',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'breathlessness',
          name: 'Breathlessness',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'congestion',
          name: 'Congestion',
          category: HealthCategory.respiratory,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.neurological: [
        HealthCondition(
          id: 'tension_headache',
          name: 'Tension headache',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'migraine',
          name: 'Migraine',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'insomnia',
          name: 'Insomnia',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'anxiety_disorders',
          name: 'Anxiety disorders',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'depression',
          name: 'Depression',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'restlessness',
          name: 'Restlessness',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'chronic_fatigue',
          name: 'Chronic fatigue syndrome',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'memory_loss',
          name: 'Memory loss',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'dementia',
          name: 'Dementia',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'parkinsons',
          name: 'Parkinson\'s disease',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'stroke',
          name: 'Stroke',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'seizure_disorders',
          name: 'Seizure disorders (epilepsy)',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'sciatica',
          name: 'Sciatica',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'neuralgia',
          name: 'Neuralgia',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'tinnitus',
          name: 'Tinnitus',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'vertigo',
          name: 'Vertigo',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'adhd',
          name: 'ADHD',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'ptsd',
          name: 'PTSD',
          category: HealthCategory.neurological,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
      ],

      HealthCategory.musculoskeletal: [
        HealthCondition(
          id: 'osteoarthritis',
          name: 'Osteoarthritis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'rheumatoid_arthritis',
          name: 'Rheumatoid arthritis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'inflammatory_arthritis',
          name: 'Inflammatory arthritis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'gout',
          name: 'Gout',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'back_pain',
          name: 'Back pain',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'spondylosis',
          name: 'Spondylosis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'fibromyalgia',
          name: 'Fibromyalgia',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'tendinitis',
          name: 'Tendinitis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'bursitis',
          name: 'Bursitis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'osteoporosis',
          name: 'Osteoporosis',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'joint_stiffness',
          name: 'Joint stiffness',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'muscle_cramps',
          name: 'Muscle cramps',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'chronic_pain',
          name: 'Chronic pain syndromes',
          category: HealthCategory.musculoskeletal,
          associatedDoshas: [DoshaType.vata],
        ),
      ],

      HealthCategory.skinHair: [
        HealthCondition(
          id: 'acne',
          name: 'Acne',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'eczema',
          name: 'Eczema (atopic dermatitis)',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'psoriasis',
          name: 'Psoriasis',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'contact_dermatitis',
          name: 'Contact dermatitis',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'urticaria',
          name: 'Urticaria (hives)',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'vitiligo',
          name: 'Vitiligo',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'rosacea',
          name: 'Rosacea',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'seborrheic_dermatitis',
          name: 'Seborrheic dermatitis',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'fungal_infections',
          name: 'Fungal infections',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'dry_skin',
          name: 'Dry skin',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'oily_skin',
          name: 'Oily skin',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'alopecia',
          name: 'Alopecia (hair loss)',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'early_greying',
          name: 'Early greying',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'scalp_disorders',
          name: 'Scalp disorders',
          category: HealthCategory.skinHair,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
      ],

      HealthCategory.metabolic: [
        HealthCondition(
          id: 'obesity',
          name: 'Obesity',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'metabolic_syndrome',
          name: 'Metabolic syndrome',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'type2_diabetes',
          name: 'Type 2 diabetes mellitus',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'insulin_resistance',
          name: 'Insulin resistance',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'hyperlipidemia',
          name: 'Hyperlipidemia (high cholesterol)',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'atherosclerosis',
          name: 'Atherosclerosis',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'hypothyroidism',
          name: 'Hypothyroidism',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'hyperthyroidism',
          name: 'Hyperthyroidism',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'pcos',
          name: 'PCOS',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'adrenal_dysregulation',
          name: 'Adrenal dysregulation',
          category: HealthCategory.metabolic,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
      ],

      HealthCategory.cardiovascular: [
        HealthCondition(
          id: 'hypertension',
          name: 'Hypertension',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'coronary_artery_disease',
          name: 'Coronary artery disease',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'angina',
          name: 'Angina',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'heart_attack',
          name: 'Myocardial infarction (heart attack)',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'heart_failure',
          name: 'Heart failure',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'arrhythmias',
          name: 'Arrhythmias',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'varicose_veins',
          name: 'Varicose veins',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'poor_circulation',
          name: 'Poor circulation',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'edema',
          name: 'Edema',
          category: HealthCategory.cardiovascular,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.reproductive: [
        HealthCondition(
          id: 'irregular_menstruation',
          name: 'Irregular menstruation',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'painful_menstruation',
          name: 'Painful menstruation (dysmenorrhea)',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'amenorrhea',
          name: 'Amenorrhea',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'menopausal_symptoms',
          name: 'Menopausal symptoms',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'endometriosis',
          name: 'Endometriosis',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'infertility',
          name: 'Infertility (male & female)',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'erectile_dysfunction',
          name: 'Erectile dysfunction',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'prostatitis',
          name: 'Prostatitis',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'bph',
          name: 'Benign prostatic hyperplasia (BPH)',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'ovarian_cysts',
          name: 'Ovarian cysts',
          category: HealthCategory.reproductive,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.liverKidney: [
        HealthCondition(
          id: 'hepatitis',
          name: 'Hepatitis',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'jaundice',
          name: 'Jaundice',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'cirrhosis',
          name: 'Cirrhosis',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'kidney_stones',
          name: 'Kidney stones',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'chronic_kidney_disease',
          name: 'Chronic kidney disease',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'uti',
          name: 'Urinary tract infection (UTI)',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'water_retention',
          name: 'Water retention (edema)',
          category: HealthCategory.liverKidney,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.autoimmune: [
        HealthCondition(
          id: 'hashimoto_thyroiditis',
          name: 'Autoimmune thyroiditis (Hashimoto)',
          category: HealthCategory.autoimmune,
          associatedDoshas: [DoshaType.kapha, DoshaType.vata],
        ),
        HealthCondition(
          id: 'lupus',
          name: 'Lupus (SLE)',
          category: HealthCategory.autoimmune,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
        HealthCondition(
          id: 'multiple_sclerosis',
          name: 'Multiple sclerosis',
          category: HealthCategory.autoimmune,
          associatedDoshas: [DoshaType.vata, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'type1_diabetes',
          name: 'Type 1 diabetes',
          category: HealthCategory.autoimmune,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
      ],

      HealthCategory.entSensory: [
        HealthCondition(
          id: 'otitis_media',
          name: 'Otitis media',
          category: HealthCategory.entSensory,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'hearing_loss',
          name: 'Hearing loss',
          category: HealthCategory.entSensory,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'conjunctivitis',
          name: 'Conjunctivitis',
          category: HealthCategory.entSensory,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'dry_eyes',
          name: 'Dry eyes',
          category: HealthCategory.entSensory,
          associatedDoshas: [DoshaType.vata],
        ),
        HealthCondition(
          id: 'sinus_polyps',
          name: 'Sinus polyps',
          category: HealthCategory.entSensory,
          associatedDoshas: [DoshaType.kapha],
        ),
      ],

      HealthCategory.dentalOral: [
        HealthCondition(
          id: 'gingivitis',
          name: 'Gingivitis',
          category: HealthCategory.dentalOral,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'periodontitis',
          name: 'Periodontitis',
          category: HealthCategory.dentalOral,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'mouth_ulcers',
          name: 'Mouth ulcers',
          category: HealthCategory.dentalOral,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'halitosis',
          name: 'Halitosis (bad breath)',
          category: HealthCategory.dentalOral,
          associatedDoshas: [DoshaType.pitta, DoshaType.kapha],
        ),
        HealthCondition(
          id: 'dry_mouth',
          name: 'Xerostomia (dry mouth)',
          category: HealthCategory.dentalOral,
          associatedDoshas: [DoshaType.vata],
        ),
      ],

      HealthCategory.infectious: [
        HealthCondition(
          id: 'recurrent_respiratory_infections',
          name: 'Recurrent respiratory infections',
          category: HealthCategory.infectious,
          associatedDoshas: [DoshaType.kapha, DoshaType.pitta],
        ),
        HealthCondition(
          id: 'recurrent_utis',
          name: 'Recurrent UTIs',
          category: HealthCategory.infectious,
          associatedDoshas: [DoshaType.pitta],
        ),
        HealthCondition(
          id: 'chronic_fungal_infections',
          name: 'Chronic fungal infections',
          category: HealthCategory.infectious,
          associatedDoshas: [DoshaType.kapha],
        ),
        HealthCondition(
          id: 'chronic_viral_reactivations',
          name: 'Chronic viral reactivations (shingles/herpes)',
          category: HealthCategory.infectious,
          associatedDoshas: [DoshaType.pitta, DoshaType.vata],
        ),
      ],
    };
  }

  static String getHealthCategoryName(HealthCategory category) {
    switch (category) {
      case HealthCategory.digestive:
        return 'Digestive Disorders';
      case HealthCategory.respiratory:
        return 'Respiratory Disorders';
      case HealthCategory.neurological:
        return 'Neurological & Mental Health';
      case HealthCategory.musculoskeletal:
        return 'Musculoskeletal & Joint';
      case HealthCategory.skinHair:
        return 'Skin & Hair Disorders';
      case HealthCategory.metabolic:
        return 'Metabolic & Lifestyle Disorders';
      case HealthCategory.cardiovascular:
        return 'Cardiovascular & Circulatory';
      case HealthCategory.reproductive:
        return 'Reproductive & Hormonal';
      case HealthCategory.liverKidney:
        return 'Liver, Kidney & Urinary Disorders';
      case HealthCategory.autoimmune:
        return 'Autoimmune & Systemic Conditions';
      case HealthCategory.entSensory:
        return 'ENT & Sensory Disorders';
      case HealthCategory.dentalOral:
        return 'Dental & Oral Conditions';
      case HealthCategory.infectious:
        return 'Infectious & Recurrent Infections';
    }
  }

  static Map<DoshaType, DoshaProfile> getDoshaProfiles() {
    return {
      DoshaType.vata: DoshaProfile(
        dosha: DoshaType.vata,
        name: 'Vata',
        description:
            'Governed by air and space elements, Vata controls movement, breathing, and nervous system functions.',
        physicalCharacteristics: [
          'Thin, light frame',
          'Dry skin and hair',
          'Cold hands and feet',
          'Variable energy levels',
          'Quick movements',
        ],
        mentalCharacteristics: [
          'Creative and imaginative',
          'Quick thinking but easily distracted',
          'Enthusiastic but may lack follow-through',
          'Prone to anxiety and worry',
          'Light, restless sleep',
        ],
        dietaryRecommendations: [
          'Favor warm, cooked foods',
          'Include healthy fats and oils',
          'Sweet, sour, and salty tastes',
          'Regular meal times',
          'Avoid cold, raw, and dry foods',
        ],
        lifestyleRecommendations: [
          'Maintain regular daily routines',
          'Practice gentle, grounding exercises',
          'Get adequate rest and sleep',
          'Stay warm and avoid excessive cold',
          'Practice relaxation and meditation',
        ],
      ),
      DoshaType.pitta: DoshaProfile(
        dosha: DoshaType.pitta,
        name: 'Pitta',
        description:
            'Governed by fire and water elements, Pitta controls digestion, metabolism, and body temperature.',
        physicalCharacteristics: [
          'Medium build with good muscle tone',
          'Warm, oily skin prone to acne',
          'Fine hair, early graying',
          'Strong, consistent energy',
          'Good circulation',
        ],
        mentalCharacteristics: [
          'Sharp intellect and focus',
          'Goal-oriented and ambitious',
          'Natural leadership qualities',
          'Prone to anger and irritability',
          'Moderate, sound sleep',
        ],
        dietaryRecommendations: [
          'Favor cool, refreshing foods',
          'Sweet, bitter, and astringent tastes',
          'Plenty of fresh fruits and vegetables',
          'Avoid spicy, oily, and acidic foods',
          'Moderate portions at regular times',
        ],
        lifestyleRecommendations: [
          'Avoid excessive heat and sun',
          'Practice cooling, moderate exercises',
          'Take breaks to prevent burnout',
          'Cultivate patience and compassion',
          'Enjoy leisure activities and nature',
        ],
      ),
      DoshaType.kapha: DoshaProfile(
        dosha: DoshaType.kapha,
        name: 'Kapha',
        description:
            'Governed by earth and water elements, Kapha provides structure, stability, and immunity.',
        physicalCharacteristics: [
          'Large, solid frame',
          'Soft, smooth, thick skin',
          'Thick, lustrous hair',
          'Steady, enduring energy',
          'Strong immune system',
        ],
        mentalCharacteristics: [
          'Calm, patient, and stable',
          'Good long-term memory',
          'Loyal and compassionate',
          'Prone to lethargy and attachment',
          'Deep, long sleep',
        ],
        dietaryRecommendations: [
          'Favor light, warm, and spicy foods',
          'Pungent, bitter, and astringent tastes',
          'Limit heavy, oily, and sweet foods',
          'Eat smaller, more frequent meals',
          'Include plenty of vegetables and spices',
        ],
        lifestyleRecommendations: [
          'Engage in vigorous, stimulating exercise',
          'Maintain active daily routines',
          'Seek variety and new experiences',
          'Stay warm and dry',
          'Cultivate motivation and enthusiasm',
        ],
      ),
    };
  }
}
