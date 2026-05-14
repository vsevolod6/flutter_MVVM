import 'package:kt9/src/features/tasks/data/datasources/in_memory_tasks_data_source.dart';
import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this._dataSource);

  final InMemoryTasksDataSource _dataSource;

  @override
  Future<List<TaskItem>> getTasks() => _dataSource.getTasks();

  @override
  Future<TaskItem> addTask({
    required String title,
    required String subject,
    required DateTime deadline,
  }) {
    return _dataSource.addTask(
      title: title,
      subject: subject,
      deadline: deadline,
    );
  }

  @override
  Future<void> deleteTask(String id) => _dataSource.deleteTask(id);

  @override
  Future<TaskItem> toggleTask(String id) => _dataSource.toggleTask(id);
}
