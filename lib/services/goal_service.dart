// lib/services/goal_service.dart

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/goal_models.dart';

class GoalService extends ChangeNotifier {
  static final GoalService _instance = GoalService._internal();
  factory GoalService() => _instance;
  GoalService._internal();

  final List<Goal> _goals = [];
  final List<DailyProgress> _dailyProgress = [];
  StreamController<List<Goal>>? _goalsController;

  List<Goal> get goals => List.unmodifiable(_goals);
  List<Goal> get activeGoals =>
      _goals.where((goal) => goal.status == GoalStatus.active).toList();
  List<Goal> get completedGoals =>
      _goals.where((goal) => goal.status == GoalStatus.completed).toList();
  List<DailyProgress> get dailyProgress => List.unmodifiable(_dailyProgress);

  Stream<List<Goal>> get goalsStream {
    _goalsController ??= StreamController<List<Goal>>.broadcast();
    return _goalsController!.stream;
  }

  // Initialize service and load data
  Future<void> initialize() async {
    await _loadGoals();
    await _loadDailyProgress();
    _notifyListeners();
  }

  // Goal CRUD Operations
  Future<void> addGoal(Goal goal) async {
    _goals.add(goal);
    await _saveGoals();
    _notifyListeners();
  }

  Future<void> updateGoal(Goal updatedGoal) async {
    final index = _goals.indexWhere((goal) => goal.id == updatedGoal.id);
    if (index != -1) {
      _goals[index] = updatedGoal;
      await _saveGoals();
      _notifyListeners();
    }
  }

  Future<void> deleteGoal(String goalId) async {
    _goals.removeWhere((goal) => goal.id == goalId);
    await _saveGoals();
    _notifyListeners();
  }

  Future<void> updateGoalProgress(String goalId, double newValue) async {
    final index = _goals.indexWhere((goal) => goal.id == goalId);
    if (index != -1) {
      final goal = _goals[index];
      final updatedGoal = goal.copyWith(currentValue: newValue);

      // Check if goal is completed
      if (updatedGoal.progressPercentage >= 100.0 &&
          goal.status != GoalStatus.completed) {
        final completedGoal = updatedGoal.copyWith(
          status: GoalStatus.completed,
          completedAt: DateTime.now(),
        );
        _goals[index] = completedGoal;
      } else {
        _goals[index] = updatedGoal;
      }

      // Update daily progress
      await _updateTodayProgress(goalId, newValue);
      await _saveGoals();
      _notifyListeners();
    }
  }

  Future<void> incrementGoalProgress(String goalId, double increment) async {
    final goal = _goals.firstWhere((g) => g.id == goalId);
    await updateGoalProgress(goalId, goal.currentValue + increment);
  }

  // Goal filtering and searching
  List<Goal> getGoalsByType(GoalType type) {
    return _goals.where((goal) => goal.type == type).toList();
  }

  List<Goal> getGoalsByTimeframe(GoalTimeframe timeframe) {
    return _goals.where((goal) => goal.timeframe == timeframe).toList();
  }

  List<Goal> getGoalsByStatus(GoalStatus status) {
    return _goals.where((goal) => goal.status == status).toList();
  }

  List<Goal> searchGoals(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _goals
        .where(
          (goal) =>
              goal.title.toLowerCase().contains(lowercaseQuery) ||
              goal.description.toLowerCase().contains(lowercaseQuery) ||
              goal.tags.any(
                (tag) => tag.toLowerCase().contains(lowercaseQuery),
              ),
        )
        .toList();
  }

  // Progress tracking
  Future<void> _updateTodayProgress(String goalId, double progress) async {
    final today = DateTime.now();
    final todayKey = '${today.year}-${today.month}-${today.day}';

    var todayProgress = _dailyProgress
        .where((p) => p.id == todayKey)
        .firstOrNull;

    if (todayProgress == null) {
      todayProgress = DailyProgress(
        id: todayKey,
        date: today,
        goalProgress: {goalId: progress},
      );
      _dailyProgress.add(todayProgress);
    } else {
      final updatedProgress = todayProgress.copyWith(
        goalProgress: {...todayProgress.goalProgress, goalId: progress},
      );
      final index = _dailyProgress.indexWhere((p) => p.id == todayKey);
      _dailyProgress[index] = updatedProgress;
    }

    await _saveDailyProgress();
  }

  DailyProgress? getProgressForDate(DateTime date) {
    final dateKey = '${date.year}-${date.month}-${date.day}';
    return _dailyProgress.where((p) => p.id == dateKey).firstOrNull;
  }

  List<DailyProgress> getProgressForDateRange(
    DateTime startDate,
    DateTime endDate,
  ) {
    return _dailyProgress.where((progress) {
      return progress.date.isAfter(
            startDate.subtract(const Duration(days: 1)),
          ) &&
          progress.date.isBefore(endDate.add(const Duration(days: 1)));
    }).toList();
  }

  // Statistics and analytics
  Map<GoalType, int> getGoalTypeStats() {
    final stats = <GoalType, int>{};
    for (final goal in _goals) {
      stats[goal.type] = (stats[goal.type] ?? 0) + 1;
    }
    return stats;
  }

  Map<GoalStatus, int> getGoalStatusStats() {
    final stats = <GoalStatus, int>{};
    for (final goal in _goals) {
      stats[goal.status] = (stats[goal.status] ?? 0) + 1;
    }
    return stats;
  }

  double getOverallProgress() {
    if (_goals.isEmpty) return 0.0;
    final totalProgress = _goals.fold(
      0.0,
      (sum, goal) => sum + goal.progressPercentage,
    );
    return totalProgress / _goals.length;
  }

  int getGoalsCompletedThisWeek() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));

    return _goals
        .where(
          (goal) =>
              goal.status == GoalStatus.completed &&
              goal.completedAt != null &&
              goal.completedAt!.isAfter(weekStart),
        )
        .length;
  }

  int getGoalsCompletedThisMonth() {
    final now = DateTime.now();
    final monthStart = DateTime(now.year, now.month, 1);

    return _goals
        .where(
          (goal) =>
              goal.status == GoalStatus.completed &&
              goal.completedAt != null &&
              goal.completedAt!.isAfter(monthStart),
        )
        .length;
  }

  List<Goal> getTopPriorityGoals({int limit = 5}) {
    final activeGoals = _goals
        .where((goal) => goal.status == GoalStatus.active)
        .toList();

    // Sort by progress (ascending) and target date (ascending)
    activeGoals.sort((a, b) {
      final progressComparison = a.progressPercentage.compareTo(
        b.progressPercentage,
      );
      if (progressComparison != 0) return progressComparison;

      if (a.targetDate != null && b.targetDate != null) {
        return a.targetDate!.compareTo(b.targetDate!);
      } else if (a.targetDate != null) {
        return -1;
      } else if (b.targetDate != null) {
        return 1;
      }
      return 0;
    });

    return activeGoals.take(limit).toList();
  }

  // Weekly progress summary
  Map<String, double> getWeeklyProgressSummary() {
    final now = DateTime.now();
    final weekStart = now.subtract(Duration(days: now.weekday - 1));
    final weekProgress = <String, double>{};

    for (int i = 0; i < 7; i++) {
      final date = weekStart.add(Duration(days: i));
      final progress = getProgressForDate(date);
      final dayName = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][i];

      if (progress != null && progress.goalProgress.isNotEmpty) {
        final avgProgress =
            progress.goalProgress.values.reduce((a, b) => a + b) /
            progress.goalProgress.length;
        weekProgress[dayName] = avgProgress;
      } else {
        weekProgress[dayName] = 0.0;
      }
    }

    return weekProgress;
  }

  // Data persistence
  Future<void> _saveGoals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final goalsJson = _goals.map((goal) => goal.toJson()).toList();
      await prefs.setString('goals', jsonEncode(goalsJson));
    } catch (e) {
      debugPrint('Error saving goals: $e');
    }
  }

  Future<void> _loadGoals() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final goalsString = prefs.getString('goals');

      if (goalsString != null) {
        final goalsJson = jsonDecode(goalsString) as List<dynamic>;
        _goals.clear();
        _goals.addAll(goalsJson.map((json) => Goal.fromJson(json)).toList());
      } else {
        // Add sample goals for first time users
        await _addSampleGoals();
      }
    } catch (e) {
      debugPrint('Error loading goals: $e');
      await _addSampleGoals();
    }
  }

  Future<void> _saveDailyProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressJson = _dailyProgress
          .map((progress) => progress.toJson())
          .toList();
      await prefs.setString('daily_progress', jsonEncode(progressJson));
    } catch (e) {
      debugPrint('Error saving daily progress: $e');
    }
  }

  Future<void> _loadDailyProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final progressString = prefs.getString('daily_progress');

      if (progressString != null) {
        final progressJson = jsonDecode(progressString) as List<dynamic>;
        _dailyProgress.clear();
        _dailyProgress.addAll(
          progressJson.map((json) => DailyProgress.fromJson(json)).toList(),
        );
      }
    } catch (e) {
      debugPrint('Error loading daily progress: $e');
    }
  }

  Future<void> _addSampleGoals() async {
    final now = DateTime.now();
    final sampleGoals = [
      Goal(
        id: '1',
        title: 'Daily Meditation',
        description: 'Meditate for 20 minutes every day',
        type: GoalType.habit,
        timeframe: GoalTimeframe.daily,
        createdAt: now,
        targetValue: 20,
        currentValue: 5,
        unit: 'minutes',
        color: Colors.purple,
        icon: Icons.self_improvement,
        tags: ['wellness', 'mindfulness'],
      ),
      Goal(
        id: '2',
        title: 'Weight Management',
        description: 'Lose 5kg through Ayurvedic diet and lifestyle',
        type: GoalType.target,
        timeframe: GoalTimeframe.quarterly,
        createdAt: now,
        targetDate: now.add(const Duration(days: 90)),
        targetValue: 5,
        currentValue: 1.5,
        unit: 'kg',
        color: Colors.green,
        icon: Icons.fitness_center,
        tags: ['health', 'diet'],
      ),
      Goal(
        id: '3',
        title: 'Herbal Tea Consumption',
        description: 'Drink 3 cups of herbal tea daily',
        type: GoalType.habit,
        timeframe: GoalTimeframe.daily,
        createdAt: now,
        targetValue: 3,
        currentValue: 1,
        unit: 'cups',
        color: Colors.orange,
        icon: Icons.local_cafe,
        tags: ['ayurveda', 'hydration'],
      ),
    ];

    _goals.addAll(sampleGoals);
    await _saveGoals();
  }

  void _notifyListeners() {
    super.notifyListeners();
    _goalsController?.add(List.unmodifiable(_goals));
  }

  @override
  void dispose() {
    _goalsController?.close();
    super.dispose();
  }
}
