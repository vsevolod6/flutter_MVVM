import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/domain/repositories/task_repository.dart';

class AddTaskUseCase {
  const AddTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskItem> call({
    required String title,
    required String subject,
    required DateTime deadline,
  }) {
    return _repository.addTask(
      title: title,
      subject: subject,
      deadline: deadline,
    );
  }
}
