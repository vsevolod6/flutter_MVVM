import 'package:flutter/widgets.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/add_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/delete_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/get_tasks_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/toggle_task_use_case.dart';

class AppScope extends InheritedWidget {
  const AppScope({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.toggleTaskUseCase,
    required this.deleteTaskUseCase,
    required super.child,
    super.key,
  });

  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final ToggleTaskUseCase toggleTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope was not found in the widget tree.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => false;
}
