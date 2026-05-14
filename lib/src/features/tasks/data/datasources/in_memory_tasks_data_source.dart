import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';

class InMemoryTasksDataSource {
  InMemoryTasksDataSource([List<TaskItem>? initialTasks])
    : _tasks = List<TaskItem>.of(initialTasks ?? const []);

  factory InMemoryTasksDataSource.seeded() {
    final now = DateTime.now();

    return InMemoryTasksDataSource([
      TaskItem(
        id: '1',
        title: 'Описать слои clean architecture',
        subject: 'Flutter',
        deadline: DateTime(now.year, now.month, now.day + 1),
        isCompleted: true,
      ),
      TaskItem(
        id: '2',
        title: 'Собрать экран на Elementary',
        subject: 'Frontend',
        deadline: DateTime(now.year, now.month, now.day + 2),
        isCompleted: false,
      ),
      TaskItem(
        id: '3',
        title: 'Проверить web-сборку',
        subject: 'Практика',
        deadline: DateTime(now.year, now.month, now.day + 4),
        isCompleted: false,
      ),
    ]);
  }

  final List<TaskItem> _tasks;
  int _nextId = 4;

  Future<List<TaskItem>> getTasks() async {
    return List<TaskItem>.unmodifiable(_tasks);
  }

  Future<TaskItem> addTask({
    required String title,
    required String subject,
    required DateTime deadline,
  }) async {
    final task = TaskItem(
      id: (_nextId++).toString(),
      title: title,
      subject: subject,
      deadline: deadline,
      isCompleted: false,
    );

    _tasks.insert(0, task);
    return task;
  }

  Future<TaskItem> toggleTask(String id) async {
    final index = _tasks.indexWhere((task) => task.id == id);

    if (index == -1) {
      throw StateError('Task with id "$id" was not found.');
    }

    final updatedTask = _tasks[index].copyWith(
      isCompleted: !_tasks[index].isCompleted,
    );
    _tasks[index] = updatedTask;

    return updatedTask;
  }

  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((task) => task.id == id);
  }
}
