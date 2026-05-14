import 'package:flutter/material.dart';
import 'package:kt9/src/app/app.dart';
import 'package:kt9/src/app/app_scope.dart';
import 'package:kt9/src/features/tasks/data/datasources/in_memory_tasks_data_source.dart';
import 'package:kt9/src/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/add_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/delete_task_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/get_tasks_use_case.dart';
import 'package:kt9/src/features/tasks/domain/use_cases/toggle_task_use_case.dart';

void main() {
  final tasksDataSource = InMemoryTasksDataSource.seeded();
  final taskRepository = TaskRepositoryImpl(tasksDataSource);

  runApp(
    AppScope(
      getTasksUseCase: GetTasksUseCase(taskRepository),
      addTaskUseCase: AddTaskUseCase(taskRepository),
      toggleTaskUseCase: ToggleTaskUseCase(taskRepository),
      deleteTaskUseCase: DeleteTaskUseCase(taskRepository),
      child: const StudyTasksApp(),
    ),
  );
}
