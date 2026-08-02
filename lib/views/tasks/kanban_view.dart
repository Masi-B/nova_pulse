import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';

class KanbanView extends StatelessWidget {
  const KanbanView({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    return Column(
      children: [
        // Top Filter Bar
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Row(
            children: [
              Text('Task Kanban', style: Theme.of(context).textTheme.headlineMedium),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _showAddTaskDialog(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.add, size: 20),
                label: const Text('New Task'),
              ),
            ],
          ),
        ),

        // Category Chips
        SizedBox(
          height: 48,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            scrollDirection: Axis.horizontal,
            itemCount: taskProvider.categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = taskProvider.categories[index];
              final isSelected = taskProvider.selectedCategory == cat;
              return FilterChip(
                selected: isSelected,
                label: Text(cat),
                selectedColor: AppColors.primary.withAlpha(50),
                checkmarkColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.primary : null,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  taskProvider.setSelectedCategory(cat);
                },
              );
            },
          ),
        ),
        const SizedBox(height: 16),

        // Kanban Board Columns
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildKanbanColumn(
                          context,
                          title: 'To Do',
                          status: TaskStatus.todo,
                          color: AppColors.primary,
                          tasks: taskProvider.tasks
                              .where((t) => t.status == TaskStatus.todo)
                              .toList(),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildKanbanColumn(
                          context,
                          title: 'In Progress',
                          status: TaskStatus.inProgress,
                          color: AppColors.warning,
                          tasks: taskProvider.tasks
                              .where((t) => t.status == TaskStatus.inProgress)
                              .toList(),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildKanbanColumn(
                          context,
                          title: 'Completed',
                          status: TaskStatus.completed,
                          color: AppColors.success,
                          tasks: taskProvider.tasks
                              .where((t) => t.status == TaskStatus.completed)
                              .toList(),
                        ),
                      ),
                    ],
                  );
                } else {
                  return DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        const TabBar(
                          tabs: [
                            Tab(text: 'To Do'),
                            Tab(text: 'In Progress'),
                            Tab(text: 'Completed'),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: TabBarView(
                            children: [
                              _buildKanbanColumn(
                                context,
                                title: 'To Do',
                                status: TaskStatus.todo,
                                color: AppColors.primary,
                                tasks: taskProvider.tasks
                                    .where((t) => t.status == TaskStatus.todo)
                                    .toList(),
                              ),
                              _buildKanbanColumn(
                                context,
                                title: 'In Progress',
                                status: TaskStatus.inProgress,
                                color: AppColors.warning,
                                tasks: taskProvider.tasks
                                    .where((t) => t.status == TaskStatus.inProgress)
                                    .toList(),
                              ),
                              _buildKanbanColumn(
                                context,
                                title: 'Completed',
                                status: TaskStatus.completed,
                                color: AppColors.success,
                                tasks: taskProvider.tasks
                                    .where((t) => t.status == TaskStatus.completed)
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKanbanColumn(
    BuildContext context, {
    required String title,
    required TaskStatus status,
    required Color color,
    required List<TaskModel> tasks,
  }) {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withAlpha(120),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withAlpha(60),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          // Column Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: color.withAlpha(20),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withAlpha(40),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${tasks.length}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Cards List
          Expanded(
            child: tasks.isEmpty
                ? Center(
                    child: Text(
                      'No tasks in $title',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return _buildTaskCard(context, task, taskProvider);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, TaskModel task, TaskProvider taskProvider) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCategoryBadge(task.category),
                _buildPriorityTag(task.priority),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              task.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              task.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.timer_outlined, size: 14, color: AppColors.secondary),
                    const SizedBox(width: 4),
                    Text(
                      '${task.focusMinutesSpent}/${task.estimatedMinutes}m',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                PopupMenuButton<TaskStatus>(
                  icon: const Icon(Icons.more_vert, size: 18),
                  onSelected: (newStatus) {
                    taskProvider.updateTaskStatus(task.id, newStatus);
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: TaskStatus.todo,
                      child: Text('Move to To Do'),
                    ),
                    const PopupMenuItem(
                      value: TaskStatus.inProgress,
                      child: Text('Move to In Progress'),
                    ),
                    const PopupMenuItem(
                      value: TaskStatus.completed,
                      child: Text('Move to Completed'),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        category,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPriorityTag(TaskPriority priority) {
    Color bg;
    String label;
    switch (priority) {
      case TaskPriority.urgent:
        bg = AppColors.danger;
        label = 'Urgent';
        break;
      case TaskPriority.high:
        bg = AppColors.warning;
        label = 'High';
        break;
      case TaskPriority.medium:
        bg = AppColors.info;
        label = 'Medium';
        break;
      case TaskPriority.low:
        bg = AppColors.success;
        label = 'Low';
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg.withAlpha(30),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: bg, width: 0.8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: bg,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showAddTaskDialog(BuildContext context) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final categoryController = TextEditingController(text: 'General');
    TaskPriority selectedPriority = TaskPriority.medium;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Add New Task'),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 400,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          labelText: 'Task Title',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: descController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Description',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: categoryController,
                        decoration: const InputDecoration(
                          labelText: 'Category (e.g. Design, Frontend, Backend)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<TaskPriority>(
                        initialValue: selectedPriority,
                        decoration: const InputDecoration(
                          labelText: 'Priority',
                          border: OutlineInputBorder(),
                        ),
                        items: TaskPriority.values.map((p) {
                          return DropdownMenuItem(
                            value: p,
                            child: Text(p.name.toUpperCase()),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => selectedPriority = val);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isNotEmpty) {
                      final newTask = TaskModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        title: titleController.text.trim(),
                        description: descController.text.trim(),
                        category: categoryController.text.trim(),
                        priority: selectedPriority,
                        status: TaskStatus.todo,
                        dueDate: DateTime.now().add(const Duration(days: 1)),
                      );
                      Provider.of<TaskProvider>(context, listen: false).addTask(newTask);
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Create Task'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
