import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/domain/repositories/task_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<List<TaskItem>> call() => _repository.getTasks();
}
