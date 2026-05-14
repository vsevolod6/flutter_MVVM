import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/domain/repositories/task_repository.dart';

class ToggleTaskUseCase {
  const ToggleTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskItem> call(String id) => _repository.toggleTask(id);
}
