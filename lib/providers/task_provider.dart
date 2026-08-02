import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      title: 'Design Dark Mode Glassmorphism System',
      description: 'Create custom dark glass card themes and gradient tokens for Nova Pulse dashboard UI.',
      category: 'UI/UX Design',
      priority: TaskPriority.urgent,
      status: TaskStatus.inProgress,
      dueDate: DateTime.now().add(const Duration(days: 1)),
      focusMinutesSpent: 60,
      estimatedMinutes: 90,
    ),
    TaskModel(
      id: '2',
      title: 'Integrate FL Chart Analytics',
      description: 'Implement weekly productivity velocity line chart and category distribution pie chart.',
      category: 'Frontend',
      priority: TaskPriority.high,
      status: TaskStatus.inProgress,
      dueDate: DateTime.now().add(const Duration(days: 2)),
      focusMinutesSpent: 45,
      estimatedMinutes: 60,
    ),
    TaskModel(
      id: '3',
      title: 'Pomodoro Countdown Ticker Ticking Sound',
      description: 'Add subtle audio cues and notification hooks for work session completion.',
      category: 'Audio/Features',
      priority: TaskPriority.medium,
      status: TaskStatus.todo,
      dueDate: DateTime.now().add(const Duration(days: 3)),
      focusMinutesSpent: 0,
      estimatedMinutes: 30,
    ),
    TaskModel(
      id: '4',
      title: 'Setup Desktop Shortcut Keys',
      description: 'Implement global hotkeys for quick task addition and focus timer toggle.',
      category: 'Desktop',
      priority: TaskPriority.medium,
      status: TaskStatus.todo,
      dueDate: DateTime.now().add(const Duration(days: 4)),
      focusMinutesSpent: 0,
      estimatedMinutes: 45,
    ),
    TaskModel(
      id: '5',
      title: 'Refactor Provider State Engine',
      description: 'Optimize state re-renders using Selectors and fine-grained Provider consumers.',
      category: 'Architecture',
      priority: TaskPriority.high,
      status: TaskStatus.completed,
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      focusMinutesSpent: 120,
      estimatedMinutes: 120,
    ),
    TaskModel(
      id: '6',
      title: 'API Authentication & Token Refresh',
      description: 'Implement secure JWT auth flow with refresh token persistence.',
      category: 'Backend Integration',
      priority: TaskPriority.low,
      status: TaskStatus.completed,
      dueDate: DateTime.now().subtract(const Duration(days: 2)),
      focusMinutesSpent: 90,
      estimatedMinutes: 90,
    ),
  ];

  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<TaskModel> get tasks {
    return _tasks.where((task) {
      final matchesQuery = task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          task.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' || task.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<String> get categories {
    final cats = _tasks.map((t) => t.category).toSet().toList();
    cats.sort();
    return ['All', ...cats];
  }

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((t) => t.status == TaskStatus.completed).length;
  int get inProgressTasks => _tasks.where((t) => t.status == TaskStatus.inProgress).length;
  int get todoTasks => _tasks.where((t) => t.status == TaskStatus.todo).length;
  int get totalFocusMinutes => _tasks.fold(0, (sum, t) => sum + t.focusMinutesSpent);

  double get completionRate => _tasks.isEmpty ? 0 : completedTasks / _tasks.length;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void updateTaskStatus(String id, TaskStatus newStatus) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].status = newStatus;
      notifyListeners();
    }
  }

  void addTask(TaskModel task) {
    _tasks.insert(0, task);
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void addFocusTime(String id, int minutes) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = _tasks[index];
      _tasks[index] = task.copyWith(
        focusMinutesSpent: task.focusMinutesSpent + minutes,
      );
      notifyListeners();
    }
  }
}
