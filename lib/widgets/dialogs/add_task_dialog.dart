import 'package:flutter/material.dart';
import '../../models/task_models.dart';
import '../../services/task_service.dart';

class AddTaskDialog extends StatefulWidget {
  final TaskService taskService;

  const AddTaskDialog({super.key, required this.taskService});

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  TaskCategory _selectedCategory = TaskCategory.ayurveda;
  TaskPriority _selectedPriority = TaskPriority.medium;
  DateTime? _dueDate;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Task'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<TaskCategory>(
              value: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
              items: TaskCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Row(
                    children: [
                      Icon(
                        _getCategoryIcon(category),
                        color: _getCategoryColor(category),
                      ),
                      const SizedBox(width: 8),
                      Text(_getCategoryName(category)),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedCategory = value!),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<TaskPriority>(
              value: _selectedPriority,
              decoration: const InputDecoration(
                labelText: 'Priority',
                border: OutlineInputBorder(),
              ),
              items: TaskPriority.values.map((priority) {
                return DropdownMenuItem(
                  value: priority,
                  child: Text(_getPriorityName(priority)),
                );
              }).toList(),
              onChanged: (value) => setState(() => _selectedPriority = value!),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: Text(
                _dueDate == null
                    ? 'Set Due Date (Optional)'
                    : 'Due: ${_formatDate(_dueDate!)}',
              ),
              onTap: _selectDueDate,
              trailing: _dueDate != null
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () => setState(() => _dueDate = null),
                    )
                  : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(onPressed: _addTask, child: const Text('Add Task')),
      ],
    );
  }

  Future<void> _selectDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _dueDate = date);
    }
  }

  void _addTask() {
    if (_titleController.text.trim().isEmpty) return;

    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory,
      priority: _selectedPriority,
      createdAt: DateTime.now(),
      dueDate: _dueDate,
    );

    widget.taskService.addTask(task);
    Navigator.pop(context, true); // Return true to indicate success
  }

  String _getCategoryName(TaskCategory category) {
    return category.name[0].toUpperCase() + category.name.substring(1);
  }

  IconData _getCategoryIcon(TaskCategory category) {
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

  Color _getCategoryColor(TaskCategory category) {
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

  String _getPriorityName(TaskPriority priority) {
    return priority.name[0].toUpperCase() + priority.name.substring(1);
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
