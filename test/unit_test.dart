import 'package:flutter_test/flutter_test.dart';
import 'package:nova_pulse/models/task_model.dart';
import 'package:nova_pulse/providers/task_provider.dart';
import 'package:nova_pulse/providers/pomodoro_provider.dart';
import 'package:nova_pulse/providers/health_provider.dart';

void main() {
  group('TaskProvider Tests', () {
    late TaskProvider taskProvider;

    setUp(() {
      taskProvider = TaskProvider();
    });

    test('Initial tasks population', () {
      expect(taskProvider.totalTasks, greaterThan(0));
      expect(taskProvider.categories.contains('All'), isTrue);
    });

    test('Filter tasks by search query', () {
      taskProvider.setSearchQuery('Glassmorphism');
      expect(taskProvider.tasks.length, 1);
      expect(taskProvider.tasks.first.title.contains('Glassmorphism'), isTrue);
    });

    test('Add new task', () {
      final initialCount = taskProvider.totalTasks;
      final newTask = TaskModel(
        id: '99',
        title: 'New Unit Test Task',
        description: 'Testing task creation flow',
        category: 'Testing',
        priority: TaskPriority.high,
        status: TaskStatus.todo,
        dueDate: DateTime.now(),
      );
      taskProvider.addTask(newTask);
      expect(taskProvider.totalTasks, initialCount + 1);
    });

    test('Update task status', () {
      final firstTask = taskProvider.tasks.first;
      taskProvider.updateTaskStatus(firstTask.id, TaskStatus.completed);
      expect(taskProvider.completedTasks, greaterThan(0));
    });
  });

  group('PomodoroProvider Tests', () {
    late PomodoroProvider pomodoroProvider;

    setUp(() {
      pomodoroProvider = PomodoroProvider();
    });

    test('Initial pomodoro state', () {
      expect(pomodoroProvider.mode, PomodoroMode.focus);
      expect(pomodoroProvider.isRunning, isFalse);
      expect(pomodoroProvider.secondsRemaining, PomodoroProvider.focusDuration);
    });

    test('Switch mode to Short Break', () {
      pomodoroProvider.switchMode(PomodoroMode.shortBreak);
      expect(pomodoroProvider.mode, PomodoroMode.shortBreak);
      expect(pomodoroProvider.secondsRemaining, PomodoroProvider.shortBreakDuration);
    });
  });

  group('HealthProvider Tests', () {
    late HealthProvider healthProvider;

    setUp(() {
      healthProvider = HealthProvider();
    });

    test('Water intake logging', () {
      final initialGlasses = healthProvider.waterGlassesDrank;
      healthProvider.addWaterGlass();
      expect(healthProvider.waterGlassesDrank, initialGlasses + 1);
      expect(healthProvider.waterMlDrank, (initialGlasses + 1) * 250);
    });

    test('Mood check-in state', () {
      healthProvider.setMood(MoodType.calm);
      expect(healthProvider.currentMood, MoodType.calm);
    });

    test('Log steps and calories', () {
      final initialSteps = healthProvider.stepsCount;
      healthProvider.logSteps(1000);
      expect(healthProvider.stepsCount, initialSteps + 1000);
    });
  });
}
