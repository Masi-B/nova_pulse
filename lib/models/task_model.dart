enum TaskPriority { low, medium, high, urgent }
enum TaskStatus { todo, inProgress, completed }

class TaskModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final TaskPriority priority;
  TaskStatus status;
  final DateTime dueDate;
  final int focusMinutesSpent;
  final int estimatedMinutes;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.dueDate,
    this.focusMinutesSpent = 0,
    this.estimatedMinutes = 45,
  });

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    TaskPriority? priority,
    TaskStatus? status,
    DateTime? dueDate,
    int? focusMinutesSpent,
    int? estimatedMinutes,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
      focusMinutesSpent: focusMinutesSpent ?? this.focusMinutesSpent,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    );
  }
}
