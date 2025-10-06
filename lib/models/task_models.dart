// lib/models/task_models.dart

import 'package:flutter/material.dart';

enum TaskPriority { low, medium, high, urgent }

enum TaskStatus { pending, inProgress, completed, cancelled }

enum TaskCategory {
  ayurveda,
  diet,
  exercise,
  meditation,
  wellness,
  personal,
  work,
  health,
}

class Task {
  final String id;
  final String title;
  final String description;
  final TaskCategory category;
  final TaskPriority priority;
  final TaskStatus status;
  final DateTime createdAt;
  final DateTime? dueDate;
  final DateTime? completedAt;
  final List<String> tags;
  final String? notes;
  final double? estimatedMinutes;
  final bool isRecurring;
  final RecurrencePattern? recurrencePattern;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    required this.category,
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.pending,
    required this.createdAt,
    this.dueDate,
    this.completedAt,
    this.tags = const [],
    this.notes,
    this.estimatedMinutes,
    this.isRecurring = false,
    this.recurrencePattern,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    TaskCategory? category,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? createdAt,
    DateTime? dueDate,
    DateTime? completedAt,
    List<String>? tags,
    String? notes,
    double? estimatedMinutes,
    bool? isRecurring,
    RecurrencePattern? recurrencePattern,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      completedAt: completedAt ?? this.completedAt,
      tags: tags ?? this.tags,
      notes: notes ?? this.notes,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.name,
      'priority': priority.name,
      'status': status.name,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'tags': tags,
      'notes': notes,
      'estimatedMinutes': estimatedMinutes,
      'isRecurring': isRecurring,
      'recurrencePattern': recurrencePattern?.toJson(),
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      category: TaskCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => TaskCategory.personal,
      ),
      priority: TaskPriority.values.firstWhere(
        (e) => e.name == json['priority'],
        orElse: () => TaskPriority.medium,
      ),
      status: TaskStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TaskStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      tags: List<String>.from(json['tags'] ?? []),
      notes: json['notes'],
      estimatedMinutes: json['estimatedMinutes']?.toDouble(),
      isRecurring: json['isRecurring'] ?? false,
      recurrencePattern: json['recurrencePattern'] != null
          ? RecurrencePattern.fromJson(json['recurrencePattern'])
          : null,
    );
  }

  Color get categoryColor {
    switch (category) {
      case TaskCategory.ayurveda:
        return const Color(0xFF8B5A2B);
      case TaskCategory.diet:
        return const Color(0xFF4CAF50);
      case TaskCategory.exercise:
        return const Color(0xFFFF7043);
      case TaskCategory.meditation:
        return const Color(0xFF9C27B0);
      case TaskCategory.wellness:
        return const Color(0xFF00ACC1);
      case TaskCategory.personal:
        return const Color(0xFF2196F3);
      case TaskCategory.work:
        return const Color(0xFF607D8B);
      case TaskCategory.health:
        return const Color(0xFFE91E63);
    }
  }

  IconData get categoryIcon {
    switch (category) {
      case TaskCategory.ayurveda:
        return Icons.spa;
      case TaskCategory.diet:
        return Icons.restaurant_menu;
      case TaskCategory.exercise:
        return Icons.fitness_center;
      case TaskCategory.meditation:
        return Icons.self_improvement;
      case TaskCategory.wellness:
        return Icons.health_and_safety;
      case TaskCategory.personal:
        return Icons.person;
      case TaskCategory.work:
        return Icons.work;
      case TaskCategory.health:
        return Icons.favorite;
    }
  }

  Color get priorityColor {
    switch (priority) {
      case TaskPriority.low:
        return Colors.green;
      case TaskPriority.medium:
        return Colors.orange;
      case TaskPriority.high:
        return Colors.red;
      case TaskPriority.urgent:
        return Colors.red.shade800;
    }
  }

  bool get isOverdue {
    if (dueDate == null || status == TaskStatus.completed) return false;
    return DateTime.now().isAfter(dueDate!);
  }

  bool get isDueToday {
    if (dueDate == null) return false;
    final now = DateTime.now();
    final due = dueDate!;
    return now.year == due.year && now.month == due.month && now.day == due.day;
  }
}

enum RecurrenceType { daily, weekly, monthly, yearly }

class RecurrencePattern {
  final RecurrenceType type;
  final int interval; // Every N days/weeks/months/years
  final List<int>? weekdays; // 1-7 for Monday-Sunday
  final int? dayOfMonth; // 1-31
  final DateTime? endDate;

  RecurrencePattern({
    required this.type,
    this.interval = 1,
    this.weekdays,
    this.dayOfMonth,
    this.endDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'interval': interval,
      'weekdays': weekdays,
      'dayOfMonth': dayOfMonth,
      'endDate': endDate?.toIso8601String(),
    };
  }

  factory RecurrencePattern.fromJson(Map<String, dynamic> json) {
    return RecurrencePattern(
      type: RecurrenceType.values.firstWhere((e) => e.name == json['type']),
      interval: json['interval'] ?? 1,
      weekdays: json['weekdays'] != null
          ? List<int>.from(json['weekdays'])
          : null,
      dayOfMonth: json['dayOfMonth'],
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
    );
  }
}
