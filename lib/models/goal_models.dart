// lib/models/goal_models.dart

import 'package:flutter/material.dart';

enum GoalType { habit, target, project, wellness }

enum GoalStatus { active, paused, completed, cancelled }

enum GoalTimeframe { daily, weekly, monthly, quarterly, yearly, longterm }

class Goal {
  final String id;
  final String title;
  final String description;
  final GoalType type;
  final GoalStatus status;
  final GoalTimeframe timeframe;
  final DateTime createdAt;
  final DateTime? targetDate;
  final DateTime? completedAt;
  final double targetValue;
  final double currentValue;
  final String unit; // e.g., "minutes", "times", "kg", "pages"
  final List<String> tags;
  final Color color;
  final IconData icon;
  final String? notes;
  final List<GoalMilestone> milestones;
  final List<String> relatedTaskIds;

  Goal({
    required this.id,
    required this.title,
    this.description = '',
    required this.type,
    this.status = GoalStatus.active,
    required this.timeframe,
    required this.createdAt,
    this.targetDate,
    this.completedAt,
    required this.targetValue,
    this.currentValue = 0.0,
    required this.unit,
    this.tags = const [],
    this.color = Colors.blue,
    this.icon = Icons.flag,
    this.notes,
    this.milestones = const [],
    this.relatedTaskIds = const [],
  });

  Goal copyWith({
    String? id,
    String? title,
    String? description,
    GoalType? type,
    GoalStatus? status,
    GoalTimeframe? timeframe,
    DateTime? createdAt,
    DateTime? targetDate,
    DateTime? completedAt,
    double? targetValue,
    double? currentValue,
    String? unit,
    List<String>? tags,
    Color? color,
    IconData? icon,
    String? notes,
    List<GoalMilestone>? milestones,
    List<String>? relatedTaskIds,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      status: status ?? this.status,
      timeframe: timeframe ?? this.timeframe,
      createdAt: createdAt ?? this.createdAt,
      targetDate: targetDate ?? this.targetDate,
      completedAt: completedAt ?? this.completedAt,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      unit: unit ?? this.unit,
      tags: tags ?? this.tags,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      notes: notes ?? this.notes,
      milestones: milestones ?? this.milestones,
      relatedTaskIds: relatedTaskIds ?? this.relatedTaskIds,
    );
  }

  double get progressPercentage {
    if (targetValue == 0) return 0.0;
    return (currentValue / targetValue * 100).clamp(0.0, 100.0);
  }

  bool get isCompleted =>
      status == GoalStatus.completed || progressPercentage >= 100.0;

  bool get isOverdue {
    if (targetDate == null || isCompleted) return false;
    return DateTime.now().isAfter(targetDate!);
  }

  int get daysRemaining {
    if (targetDate == null) return 0;
    return targetDate!.difference(DateTime.now()).inDays;
  }

  String get progressText {
    return '${currentValue.toStringAsFixed(currentValue.truncateToDouble() == currentValue ? 0 : 1)} / ${targetValue.toStringAsFixed(targetValue.truncateToDouble() == targetValue ? 0 : 1)} $unit';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.name,
      'status': status.name,
      'timeframe': timeframe.name,
      'createdAt': createdAt.toIso8601String(),
      'targetDate': targetDate?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'targetValue': targetValue,
      'currentValue': currentValue,
      'unit': unit,
      'tags': tags,
      'color': color.value,
      'icon': icon.codePoint,
      'notes': notes,
      'milestones': milestones.map((m) => m.toJson()).toList(),
      'relatedTaskIds': relatedTaskIds,
    };
  }

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      type: GoalType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => GoalType.target,
      ),
      status: GoalStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => GoalStatus.active,
      ),
      timeframe: GoalTimeframe.values.firstWhere(
        (e) => e.name == json['timeframe'],
        orElse: () => GoalTimeframe.monthly,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      targetDate: json['targetDate'] != null
          ? DateTime.parse(json['targetDate'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      targetValue: json['targetValue'].toDouble(),
      currentValue: (json['currentValue'] ?? 0.0).toDouble(),
      unit: json['unit'],
      tags: List<String>.from(json['tags'] ?? []),
      color: Color(json['color'] ?? Colors.blue.value),
      icon: IconData(
        json['icon'] ?? Icons.flag.codePoint,
        fontFamily: 'MaterialIcons',
      ),
      notes: json['notes'],
      milestones:
          (json['milestones'] as List<dynamic>?)
              ?.map((m) => GoalMilestone.fromJson(m))
              .toList() ??
          [],
      relatedTaskIds: List<String>.from(json['relatedTaskIds'] ?? []),
    );
  }
}

class GoalMilestone {
  final String id;
  final String title;
  final double targetValue;
  final DateTime targetDate;
  final bool isCompleted;
  final DateTime? completedAt;
  final String? notes;

  GoalMilestone({
    required this.id,
    required this.title,
    required this.targetValue,
    required this.targetDate,
    this.isCompleted = false,
    this.completedAt,
    this.notes,
  });

  GoalMilestone copyWith({
    String? id,
    String? title,
    double? targetValue,
    DateTime? targetDate,
    bool? isCompleted,
    DateTime? completedAt,
    String? notes,
  }) {
    return GoalMilestone(
      id: id ?? this.id,
      title: title ?? this.title,
      targetValue: targetValue ?? this.targetValue,
      targetDate: targetDate ?? this.targetDate,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'targetValue': targetValue,
      'targetDate': targetDate.toIso8601String(),
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
      'notes': notes,
    };
  }

  factory GoalMilestone.fromJson(Map<String, dynamic> json) {
    return GoalMilestone(
      id: json['id'],
      title: json['title'],
      targetValue: json['targetValue'].toDouble(),
      targetDate: DateTime.parse(json['targetDate']),
      isCompleted: json['isCompleted'] ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      notes: json['notes'],
    );
  }
}

class DailyProgress {
  final String id;
  final DateTime date;
  final Map<String, double> goalProgress; // goalId -> progress value
  final Map<String, bool> taskCompletions; // taskId -> completed
  final double overallWellnessScore;
  final String? notes;
  final List<String> achievements;

  DailyProgress({
    required this.id,
    required this.date,
    this.goalProgress = const {},
    this.taskCompletions = const {},
    this.overallWellnessScore = 0.0,
    this.notes,
    this.achievements = const [],
  });

  DailyProgress copyWith({
    String? id,
    DateTime? date,
    Map<String, double>? goalProgress,
    Map<String, bool>? taskCompletions,
    double? overallWellnessScore,
    String? notes,
    List<String>? achievements,
  }) {
    return DailyProgress(
      id: id ?? this.id,
      date: date ?? this.date,
      goalProgress: goalProgress ?? this.goalProgress,
      taskCompletions: taskCompletions ?? this.taskCompletions,
      overallWellnessScore: overallWellnessScore ?? this.overallWellnessScore,
      notes: notes ?? this.notes,
      achievements: achievements ?? this.achievements,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'goalProgress': goalProgress,
      'taskCompletions': taskCompletions,
      'overallWellnessScore': overallWellnessScore,
      'notes': notes,
      'achievements': achievements,
    };
  }

  factory DailyProgress.fromJson(Map<String, dynamic> json) {
    return DailyProgress(
      id: json['id'],
      date: DateTime.parse(json['date']),
      goalProgress: Map<String, double>.from(json['goalProgress'] ?? {}),
      taskCompletions: Map<String, bool>.from(json['taskCompletions'] ?? {}),
      overallWellnessScore: (json['overallWellnessScore'] ?? 0.0).toDouble(),
      notes: json['notes'],
      achievements: List<String>.from(json['achievements'] ?? []),
    );
  }
}
