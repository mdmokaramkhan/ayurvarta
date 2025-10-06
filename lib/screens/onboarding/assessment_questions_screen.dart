import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/constants.dart';
import '../../models/assessment_models.dart';
import '../../services/assessment_service.dart';
import 'vikriti_assessment_screen.dart';

class AssessmentQuestionsScreen extends StatefulWidget {
  const AssessmentQuestionsScreen({super.key});

  @override
  State<AssessmentQuestionsScreen> createState() =>
      _AssessmentQuestionsScreenState();
}

class _AssessmentQuestionsScreenState extends State<AssessmentQuestionsScreen> {
  late List<AssessmentQuestion> questions;
  late PageController pageController;
  int currentQuestionIndex = 0;
  List<AssessmentAnswer> answers = [];
  int? selectedOptionIndex;

  @override
  void initState() {
    super.initState();
    questions = AssessmentService.getAssessmentQuestions();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void _selectOption(int optionIndex) {
    // Add haptic feedback for better UX
    HapticFeedback.lightImpact();

    setState(() {
      selectedOptionIndex = optionIndex;
    });
  }

  void _nextQuestion() {
    if (selectedOptionIndex == null) return;

    // Add haptic feedback
    HapticFeedback.selectionClick();

    // Save answer
    final currentQuestion = questions[currentQuestionIndex];
    final selectedOption = currentQuestion.options[selectedOptionIndex!];

    answers.add(
      AssessmentAnswer(
        questionId: currentQuestion.id,
        selectedOptionIndex: selectedOptionIndex!,
        selectedOption: selectedOption,
      ),
    );

    if (currentQuestionIndex < questions.length - 1) {
      // Move to next question
      setState(() {
        currentQuestionIndex++;
        selectedOptionIndex = null;
      });

      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Assessment complete - navigate to results
      _completeAssessment();
    }
  }

  void _previousQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
        // Remove the last answer
        if (answers.isNotEmpty) {
          answers.removeLast();
        }
        selectedOptionIndex = null;
      });

      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _completeAssessment() {
    // Navigate to Vikriti (health conditions) assessment
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => VikritiAssessmentScreen(prakritAnswers: answers),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Exit Assessment?'),
          content: const Text(
            'Are you sure you want to exit? Your progress will be lost.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Continue Assessment'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(); // Exit assessment
              },
              child: Text(
                'Exit',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          ],
        );
      },
    );
  }

  Color _getCategoryColor(QuestionCategory category) {
    switch (category) {
      case QuestionCategory.physical:
        return AppColors.vata;
      case QuestionCategory.mental:
        return AppColors.pitta;
      case QuestionCategory.digestion:
        return AppColors.kapha;
      case QuestionCategory.lifestyle:
        return AppColors.primary;
    }
  }

  String _getCategoryName(QuestionCategory category) {
    switch (category) {
      case QuestionCategory.physical:
        return 'Physical';
      case QuestionCategory.mental:
        return 'Mental';
      case QuestionCategory.digestion:
        return 'Digestion';
      case QuestionCategory.lifestyle:
        return 'Lifestyle';
    }
  }

  IconData _getCategoryIcon(QuestionCategory category) {
    switch (category) {
      case QuestionCategory.physical:
        return Icons.accessibility_new;
      case QuestionCategory.mental:
        return Icons.psychology;
      case QuestionCategory.digestion:
        return Icons.restaurant;
      case QuestionCategory.lifestyle:
        return Icons.directions_walk;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.height < 700;
    final currentQuestion = questions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dosha Assessment',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: isSmallScreen ? 16 : null,
              ),
            ),
            Text(
              'Question ${currentQuestionIndex + 1} of ${questions.length}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontSize: isSmallScreen ? 11 : 12,
              ),
            ),
          ],
        ),
        backgroundColor: colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: currentQuestionIndex > 0
              ? _previousQuestion
              : () => _showExitDialog(context),
          tooltip: currentQuestionIndex > 0
              ? 'Previous Question'
              : 'Exit Assessment',
        ),
        actions: [
          // Progress indicator in app bar
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${(progress * 100).round()}%',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: isSmallScreen ? 11 : 12,
                  ),
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(12),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: colorScheme.surfaceVariant.withOpacity(0.5),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _getCategoryColor(currentQuestion.category),
                  ),
                  borderRadius: BorderRadius.circular(6),
                  minHeight: isSmallScreen ? 4 : 6,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: isSmallScreen ? 16 : 24),

            // Category and progress section
            Container(
              margin: EdgeInsets.symmetric(horizontal: isSmallScreen ? 16 : 24),
              child: Row(
                children: [
                  // Category indicator
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 10 : 12,
                      vertical: isSmallScreen ? 4 : 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(
                        currentQuestion.category,
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getCategoryColor(
                          currentQuestion.category,
                        ).withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getCategoryIcon(currentQuestion.category),
                          size: isSmallScreen ? 14 : 16,
                          color: _getCategoryColor(currentQuestion.category),
                        ),
                        SizedBox(width: isSmallScreen ? 4 : 6),
                        Text(
                          _getCategoryName(currentQuestion.category),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: _getCategoryColor(currentQuestion.category),
                            fontWeight: FontWeight.w600,
                            fontSize: isSmallScreen ? 11 : 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Question counter with animation
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 8 : 10,
                      vertical: isSmallScreen ? 4 : 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceVariant.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      '${currentQuestionIndex + 1} / ${questions.length}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w500,
                        fontSize: isSmallScreen ? 10 : 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index];
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isSmallScreen ? 16 : 24,
                        vertical: isSmallScreen ? 12 : 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: isSmallScreen ? 12 : 16),

                          // Question container with better styling
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
                            decoration: BoxDecoration(
                              color: _getCategoryColor(
                                question.category,
                              ).withOpacity(0.05),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: _getCategoryColor(
                                  question.category,
                                ).withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              question.question,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                                height: 1.3,
                                fontSize: isSmallScreen ? 18 : null,
                              ),
                            ),
                          ),

                          SizedBox(height: isSmallScreen ? 20 : 28),

                          // Options with improved design
                          ...question.options.asMap().entries.map((entry) {
                            final optionIndex = entry.key;
                            final option = entry.value;
                            final isSelected =
                                selectedOptionIndex == optionIndex;

                            return Container(
                              margin: EdgeInsets.only(
                                bottom: isSmallScreen ? 10 : 12,
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => _selectOption(optionIndex),
                                  borderRadius: BorderRadius.circular(16),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: EdgeInsets.all(
                                      isSmallScreen ? 16 : 20,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? _getCategoryColor(
                                              question.category,
                                            ).withOpacity(0.1)
                                          : colorScheme.surfaceVariant
                                                .withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isSelected
                                            ? _getCategoryColor(
                                                question.category,
                                              )
                                            : colorScheme.outline.withOpacity(
                                                0.2,
                                              ),
                                        width: isSelected ? 2 : 1,
                                      ),
                                      boxShadow: isSelected
                                          ? [
                                              BoxShadow(
                                                color: _getCategoryColor(
                                                  question.category,
                                                ).withOpacity(0.1),
                                                blurRadius: 8,
                                                offset: const Offset(0, 2),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        // Custom radio button
                                        AnimatedContainer(
                                          duration: const Duration(
                                            milliseconds: 200,
                                          ),
                                          width: isSmallScreen ? 18 : 20,
                                          height: isSmallScreen ? 18 : 20,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: isSelected
                                                ? _getCategoryColor(
                                                    question.category,
                                                  )
                                                : Colors.transparent,
                                            border: Border.all(
                                              color: isSelected
                                                  ? _getCategoryColor(
                                                      question.category,
                                                    )
                                                  : colorScheme.outline,
                                              width: 2,
                                            ),
                                          ),
                                          child: isSelected
                                              ? Icon(
                                                  Icons.check,
                                                  size: isSmallScreen ? 10 : 12,
                                                  color: Colors.white,
                                                )
                                              : null,
                                        ),
                                        SizedBox(
                                          width: isSmallScreen ? 14 : 16,
                                        ),
                                        Expanded(
                                          child: Text(
                                            option.text,
                                            style: theme.textTheme.bodyLarge
                                                ?.copyWith(
                                                  color: isSelected
                                                      ? colorScheme.onSurface
                                                      : colorScheme
                                                            .onSurfaceVariant,
                                                  fontWeight: isSelected
                                                      ? FontWeight.w500
                                                      : FontWeight.normal,
                                                  height: 1.4,
                                                  fontSize: isSmallScreen
                                                      ? 14
                                                      : null,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),

                          // Bottom spacing for better scroll experience
                          SizedBox(height: isSmallScreen ? 80 : 100),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom navigation with improved design
            Container(
              padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: colorScheme.outline.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    // Previous button (if not first question)
                    if (currentQuestionIndex > 0) ...[
                      Expanded(
                        flex: 1,
                        child: OutlinedButton(
                          onPressed: _previousQuestion,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colorScheme.onSurface,
                            side: BorderSide(
                              color: colorScheme.outline.withOpacity(0.5),
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: isSmallScreen ? 12 : 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.arrow_back,
                                size: isSmallScreen ? 16 : 18,
                              ),
                              SizedBox(width: isSmallScreen ? 6 : 8),
                              Text(
                                'Previous',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  fontSize: isSmallScreen ? 13 : 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: isSmallScreen ? 12 : 16),
                    ],

                    // Next/Complete button
                    Expanded(
                      flex: currentQuestionIndex > 0 ? 2 : 1,
                      child: ElevatedButton(
                        onPressed: selectedOptionIndex != null
                            ? _nextQuestion
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedOptionIndex != null
                              ? _getCategoryColor(currentQuestion.category)
                              : colorScheme.surfaceVariant,
                          foregroundColor: selectedOptionIndex != null
                              ? Colors.white
                              : colorScheme.onSurfaceVariant,
                          padding: EdgeInsets.symmetric(
                            vertical: isSmallScreen ? 12 : 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: selectedOptionIndex != null ? 2 : 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              currentQuestionIndex == questions.length - 1
                                  ? 'Complete Assessment'
                                  : 'Next Question',
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: selectedOptionIndex != null
                                    ? Colors.white
                                    : colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                                fontSize: isSmallScreen ? 13 : 14,
                              ),
                            ),
                            SizedBox(width: isSmallScreen ? 6 : 8),
                            Icon(
                              currentQuestionIndex == questions.length - 1
                                  ? Icons.check_circle
                                  : Icons.arrow_forward,
                              size: isSmallScreen ? 16 : 18,
                              color: selectedOptionIndex != null
                                  ? Colors.white
                                  : colorScheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
