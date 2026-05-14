import 'package:elementary/elementary.dart';
import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/add_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/delete_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/get_tasks_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/toggle_task_use_case.dart';

class TaskBoardModel extends ElementaryModel {
  TaskBoardModel({
    required GetTasksUseCase getTasksUseCase,
    required AddTaskUseCase addTaskUseCase,
    required ToggleTaskUseCase toggleTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
  }) : _getTasksUseCase = getTasksUseCase,
       _addTaskUseCase = addTaskUseCase,
       _toggleTaskUseCase = toggleTaskUseCase,
       _deleteTaskUseCase = deleteTaskUseCase;

  final GetTasksUseCase _getTasksUseCase;
  final AddTaskUseCase _addTaskUseCase;
  final ToggleTaskUseCase _toggleTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;

  Future<List<TaskItem>> loadTasks() => _getTasksUseCase();

  Future<void> addTask({required String title, required String subject}) async {
    await _addTaskUseCase(
      title: title,
      subject: subject.isEmpty ? 'Без предмета' : subject,
      deadline: DateTime.now().add(const Duration(days: 3)),
    );
  }

  Future<void> toggleTask(String id) async {
    await _toggleTaskUseCase(id);
  }

  Future<void> deleteTask(String id) => _deleteTaskUseCase(id);
}
