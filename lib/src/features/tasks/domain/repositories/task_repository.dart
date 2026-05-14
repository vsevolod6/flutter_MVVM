import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';

abstract interface class TaskRepository {
  Future<List<TaskItem>> getTasks();

  Future<TaskItem> addTask({
    required String title,
    required String subject,
    required DateTime deadline,
  });

  Future<TaskItem> toggleTask(String id);

  Future<void> deleteTask(String id);
}
