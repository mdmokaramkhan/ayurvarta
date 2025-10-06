// lib/services/task_service.dart

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_models.dart';

class TaskService extends ChangeNotifier {
  static final TaskService _instance = TaskService._internal();
  factory TaskService() => _instance;
  TaskService._internal();

  final List<Task> _tasks = [];
  StreamController<List<Task>>? _tasksController;

  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Task> get activeTasks => _tasks
      .where(
        (task) =>
            task.status != TaskStatus.completed &&
            task.status != TaskStatus.cancelled,
      )
      .toList();
  List<Task> get completedTasks =>
      _tasks.where((task) => task.status == TaskStatus.completed).toList();
  List<Task> get todayTasks => _tasks.where((task) => task.isDueToday).toList();
  List<Task> get overdueTasks =>
      _tasks.where((task) => task.isOverdue).toList();

  Stream<List<Task>> get tasksStream {
    _tasksController ??= StreamController<List<Task>>.broadcast();
    return _tasksController!.stream;
  }

  // Initialize service and load data
  Future<void> initialize() async {
    await _loadTasks();
    _notifyListeners();
  }

  // CRUD Operations
  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await _saveTasks();
    _notifyListeners();
  }

  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      await _saveTasks();
      _notifyListeners();
    }
  }

  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
    await _saveTasks();
    _notifyListeners();
  }

  Future<void> completeTask(String taskId) async {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        status: TaskStatus.completed,
        completedAt: DateTime.now(),
      );
      await _saveTasks();
      _notifyListeners();
    }
  }

  Future<void> toggleTaskStatus(String taskId) async {
    final task = _tasks.firstWhere((t) => t.id == taskId);
    final newStatus = task.status == TaskStatus.completed
        ? TaskStatus.pending
        : TaskStatus.completed;

    await updateTask(
      task.copyWith(
        status: newStatus,
        completedAt: newStatus == TaskStatus.completed ? DateTime.now() : null,
      ),
    );
  }

  // Filtering and searching
  List<Task> getTasksByCategory(TaskCategory category) {
    return _tasks.where((task) => task.category == category).toList();
  }

  List<Task> getTasksByPriority(TaskPriority priority) {
    return _tasks.where((task) => task.priority == priority).toList();
  }

  List<Task> getTasksByStatus(TaskStatus status) {
    return _tasks.where((task) => task.status == status).toList();
  }

  List<Task> searchTasks(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _tasks
        .where(
          (task) =>
              task.title.toLowerCase().contains(lowercaseQuery) ||
              task.description.toLowerCase().contains(lowercaseQuery) ||
              task.tags.any(
                (tag) => tag.toLowerCase().contains(lowercaseQuery),
              ),
        )
        .toList();
  }

  List<Task> getTasksForDateRange(DateTime startDate, DateTime endDate) {
    return _tasks
        .where(
          (task) =>
              task.dueDate != null &&
              task.dueDate!.isAfter(
                startDate.subtract(const Duration(days: 1)),
              ) &&
              task.dueDate!.isBefore(endDate.add(const Duration(days: 1))),
        )
        .toList();
  }

  // Statistics
  Map<TaskCategory, int> getCategoryStats() {
    final stats = <TaskCategory, int>{};
    for (final task in _tasks) {
      stats[task.category] = (stats[task.category] ?? 0) + 1;
    }
    return stats;
  }

  Map<TaskStatus, int> getStatusStats() {
    final stats = <TaskStatus, int>{};
    for (final task in _tasks) {
      stats[task.status] = (stats[task.status] ?? 0) + 1;
    }
    return stats;
  }

  double getCompletionRate() {
    if (_tasks.isEmpty) return 0.0;
    final completedCount = _tasks
        .where((task) => task.status == TaskStatus.completed)
        .length;
    return (completedCount / _tasks.length) * 100;
  }

  // Productivity metrics
  int getCompletedTasksToday() {
    final today = DateTime.now();
    return _tasks
        .where(
          (task) =>
              task.status == TaskStatus.completed &&
              task.completedAt != null &&
              task.completedAt!.year == today.year &&
              task.completedAt!.month == today.month &&
              task.completedAt!.day == today.day,
        )
        .length;
  }

  double getAverageCompletionTime() {
    final completedTasks = _tasks
        .where(
          (task) =>
              task.status == TaskStatus.completed && task.completedAt != null,
        )
        .toList();

    if (completedTasks.isEmpty) return 0.0;

    double totalHours = 0.0;
    for (final task in completedTasks) {
      final duration = task.completedAt!.difference(task.createdAt);
      totalHours += duration.inHours;
    }

    return totalHours / completedTasks.length;
  }

  // Bulk operations
  Future<void> bulkUpdateTasks(List<Task> tasks) async {
    for (final task in tasks) {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
      }
    }
    await _saveTasks();
    _notifyListeners();
  }

  Future<void> bulkDeleteTasks(List<String> taskIds) async {
    _tasks.removeWhere((task) => taskIds.contains(task.id));
    await _saveTasks();
    _notifyListeners();
  }

  // Recurring tasks
  Future<void> generateRecurringTasks() async {
    final now = DateTime.now();
    final recurringTasks = _tasks.where((task) => task.isRecurring).toList();

    for (final task in recurringTasks) {
      if (task.recurrencePattern != null) {
        final nextDueDate = _calculateNextDueDate(task);
        if (nextDueDate != null && !_hasTaskForDate(task, nextDueDate)) {
          final newTask = task.copyWith(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            createdAt: now,
            dueDate: nextDueDate,
            status: TaskStatus.pending,
            completedAt: null,
          );
          await addTask(newTask);
        }
      }
    }
  }

  DateTime? _calculateNextDueDate(Task task) {
    if (task.recurrencePattern == null || task.dueDate == null) return null;

    final pattern = task.recurrencePattern!;
    final lastDue = task.dueDate!;

    switch (pattern.type) {
      case RecurrenceType.daily:
        return lastDue.add(Duration(days: pattern.interval));
      case RecurrenceType.weekly:
        return lastDue.add(Duration(days: 7 * pattern.interval));
      case RecurrenceType.monthly:
        return DateTime(
          lastDue.year,
          lastDue.month + pattern.interval,
          lastDue.day,
        );
      case RecurrenceType.yearly:
        return DateTime(
          lastDue.year + pattern.interval,
          lastDue.month,
          lastDue.day,
        );
    }
  }

  bool _hasTaskForDate(Task originalTask, DateTime date) {
    return _tasks.any(
      (task) =>
          task.title == originalTask.title &&
          task.dueDate != null &&
          task.dueDate!.year == date.year &&
          task.dueDate!.month == date.month &&
          task.dueDate!.day == date.day,
    );
  }

  // Data persistence
  Future<void> _saveTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksJson = _tasks.map((task) => task.toJson()).toList();
      await prefs.setString('tasks', jsonEncode(tasksJson));
    } catch (e) {
      debugPrint('Error saving tasks: $e');
    }
  }

  Future<void> _loadTasks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final tasksString = prefs.getString('tasks');

      if (tasksString != null) {
        final tasksJson = jsonDecode(tasksString) as List<dynamic>;
        _tasks.clear();
        _tasks.addAll(tasksJson.map((json) => Task.fromJson(json)).toList());
      } else {
        // Add sample tasks for first time users
        await _addSampleTasks();
      }
    } catch (e) {
      debugPrint('Error loading tasks: $e');
      await _addSampleTasks();
    }
  }

  Future<void> _addSampleTasks() async {
    final now = DateTime.now();
    final sampleTasks = [
      Task(
        id: '1',
        title: 'Morning Meditation',
        description: 'Start the day with 10 minutes of mindfulness meditation',
        category: TaskCategory.meditation,
        priority: TaskPriority.high,
        createdAt: now,
        dueDate: DateTime(now.year, now.month, now.day, 7, 0),
        isRecurring: true,
        recurrencePattern: RecurrencePattern(type: RecurrenceType.daily),
      ),
      Task(
        id: '2',
        title: 'Drink Herbal Tea',
        description: 'Have an Ayurvedic herbal tea blend',
        category: TaskCategory.ayurveda,
        priority: TaskPriority.medium,
        createdAt: now,
        dueDate: DateTime(now.year, now.month, now.day, 16, 0),
      ),
      Task(
        id: '3',
        title: 'Review Diet Plan',
        description: 'Check today\'s meal plan and prepare ingredients',
        category: TaskCategory.diet,
        priority: TaskPriority.medium,
        createdAt: now,
        dueDate: DateTime(now.year, now.month, now.day, 9, 0),
      ),
    ];

    _tasks.addAll(sampleTasks);
    await _saveTasks();
  }

  void _notifyListeners() {
    super.notifyListeners();
    _tasksController?.add(List.unmodifiable(_tasks));
  }

  @override
  void dispose() {
    _tasksController?.close();
    super.dispose();
  }
}
