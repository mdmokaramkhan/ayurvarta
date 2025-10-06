// lib/screens/onboarding/vikriti_assessment_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../models/assessment_models.dart';
import '../../services/assessment_service.dart';
import 'assessment_results_screen.dart';

class VikritiAssessmentScreen extends StatefulWidget {
  final List<AssessmentAnswer> prakritAnswers;

  const VikritiAssessmentScreen({super.key, required this.prakritAnswers});

  @override
  State<VikritiAssessmentScreen> createState() =>
      _VikritiAssessmentScreenState();
}

class _VikritiAssessmentScreenState extends State<VikritiAssessmentScreen> {
  final Map<HealthCategory, List<String>> selectedConditions = {};
  final ScrollController _scrollController = ScrollController();
  late Map<HealthCategory, List<HealthCondition>> healthConditions;

  @override
  void initState() {
    super.initState();
    healthConditions = AssessmentService.getHealthConditions();

    // Initialize empty selections for all categories
    for (HealthCategory category in HealthCategory.values) {
      selectedConditions[category] = [];
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleCondition(HealthCategory category, String conditionId) {
    setState(() {
      final conditions = selectedConditions[category]!;
      if (conditions.contains(conditionId)) {
        conditions.remove(conditionId);
      } else {
        conditions.add(conditionId);
      }
    });

    // Haptic feedback
    HapticFeedback.lightImpact();
  }

  void _completeAssessment() {
    // Create Vikriti answers
    List<VikritiAnswer> vikritiAnswers = [];

    for (HealthCategory category in HealthCategory.values) {
      final conditions = selectedConditions[category] ?? [];
      if (conditions.isNotEmpty) {
        vikritiAnswers.add(
          VikritiAnswer(category: category, selectedConditionIds: conditions),
        );
      }
    }

    // Create complete assessment result
    final result = AssessmentService.createCompleteAssessmentResult(
      widget.prakritAnswers,
      vikritiAnswers,
    );

    // Navigate to results
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AssessmentResultsScreen(result: result),
      ),
    );
  }

  int get totalSelectedConditions {
    return selectedConditions.values
        .map((conditions) => conditions.length)
        .fold(0, (sum, count) => sum + count);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Health Conditions (Vikriti)',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress and instructions
          Container(
            padding: EdgeInsets.all(isTablet ? 24 : 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colorScheme.primaryContainer.withOpacity(0.4),
                  theme.colorScheme.primaryContainer.withOpacity(0.1),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.health_and_safety_outlined,
                          color: theme.colorScheme.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Health Assessment',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Select conditions you currently experience',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: theme.colorScheme.outline.withOpacity(0.2),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: 16,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                totalSelectedConditions > 0
                                    ? '$totalSelectedConditions condition${totalSelectedConditions == 1 ? '' : 's'} selected'
                                    : 'Tap categories to expand and select conditions',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurface
                                      .withOpacity(0.8),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Health conditions list
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.all(isTablet ? 24 : 16),
              child: Column(
                children: HealthCategory.values.map((category) {
                  final conditions = healthConditions[category] ?? [];
                  final categoryName = AssessmentService.getHealthCategoryName(
                    category,
                  );
                  final selectedForCategory =
                      selectedConditions[category] ?? [];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selectedForCategory.isNotEmpty
                            ? theme.colorScheme.primary.withOpacity(0.3)
                            : theme.colorScheme.outline.withOpacity(0.2),
                        width: selectedForCategory.isNotEmpty ? 1.5 : 1,
                      ),
                    ),
                    child: Theme(
                      data: theme.copyWith(
                        dividerColor: Colors.transparent,
                        expansionTileTheme: ExpansionTileThemeData(
                          backgroundColor: Colors.transparent,
                          collapsedBackgroundColor: Colors.transparent,
                          tilePadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          childrenPadding: EdgeInsets.zero,
                        ),
                      ),
                      child: ExpansionTile(
                        initiallyExpanded: selectedForCategory.isNotEmpty,
                        title: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: selectedForCategory.isNotEmpty
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.outline.withOpacity(
                                        0.4,
                                      ),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                categoryName,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                            if (selectedForCategory.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${selectedForCategory.length}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            const SizedBox(width: 4),
                          ],
                        ),
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              children: [
                                for (int i = 0; i < conditions.length; i++) ...[
                                  Builder(
                                    builder: (context) {
                                      final condition = conditions[i];
                                      final isSelected = selectedForCategory
                                          .contains(condition.id);

                                      return Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () => _toggleCondition(
                                            category,
                                            condition.id,
                                          ),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 14,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? theme
                                                        .colorScheme
                                                        .primaryContainer
                                                        .withOpacity(0.3)
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width: 20,
                                                  height: 20,
                                                  child: Checkbox(
                                                    value: isSelected,
                                                    onChanged: (_) =>
                                                        _toggleCondition(
                                                          category,
                                                          condition.id,
                                                        ),
                                                    activeColor: theme
                                                        .colorScheme
                                                        .primary,
                                                    checkColor: theme
                                                        .colorScheme
                                                        .onPrimary,
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                    visualDensity:
                                                        VisualDensity.compact,
                                                    side: BorderSide(
                                                      color: isSelected
                                                          ? theme
                                                                .colorScheme
                                                                .primary
                                                          : theme
                                                                .colorScheme
                                                                .outline
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                      width: 1.5,
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            3,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 14),
                                                Expanded(
                                                  child: Text(
                                                    condition.name,
                                                    style: theme
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: isSelected
                                                              ? theme
                                                                    .colorScheme
                                                                    .onSurface
                                                              : theme
                                                                    .colorScheme
                                                                    .onSurface
                                                                    .withOpacity(
                                                                      0.85,
                                                                    ),
                                                          fontWeight: isSelected
                                                              ? FontWeight.w500
                                                              : FontWeight
                                                                    .normal,
                                                          height: 1.3,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  if (i < conditions.length - 1)
                                    Divider(
                                      color: theme.colorScheme.outline
                                          .withOpacity(0.1),
                                      height: 1,
                                      indent: 50,
                                      endIndent: 16,
                                    ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Action buttons
          Container(
            padding: EdgeInsets.all(isTablet ? 24 : 20),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.shadow.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (totalSelectedConditions > 0)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer.withOpacity(
                          0.3,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: theme.colorScheme.primary.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: theme.colorScheme.primary,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$totalSelectedConditions health condition${totalSelectedConditions == 1 ? '' : 's'} selected',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                  Row(
                    children: [
                      // Skip button
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Complete assessment without Vikriti data
                            final result =
                                AssessmentService.createAssessmentResult(
                                  widget.prakritAnswers,
                                );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AssessmentResultsScreen(result: result),
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.skip_next,
                            size: 18,
                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                          ),
                          label: Text(
                            'Skip',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.8,
                              ),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(
                              color: theme.colorScheme.outline.withOpacity(0.5),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Complete button
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _completeAssessment,
                          icon: Icon(
                            Icons.arrow_forward,
                            size: 18,
                            color: theme.colorScheme.onPrimary,
                          ),
                          label: Text(
                            totalSelectedConditions > 0
                                ? 'Complete Assessment'
                                : 'Continue',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: theme.colorScheme.primary,
                            foregroundColor: theme.colorScheme.onPrimary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: totalSelectedConditions > 0 ? 3 : 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
