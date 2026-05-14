import 'package:elementary/elementary.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:kt9/src/app/app_scope.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_model.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_screen.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_state.dart';

TaskBoardWidgetModel defaultTaskBoardWidgetModelFactory(BuildContext context) {
  final scope = AppScope.of(context);

  return TaskBoardWidgetModel(
    TaskBoardModel(
      getTasksUseCase: scope.getTasksUseCase,
      addTaskUseCase: scope.addTaskUseCase,
      toggleTaskUseCase: scope.toggleTaskUseCase,
      deleteTaskUseCase: scope.deleteTaskUseCase,
    ),
  );
}

abstract interface class ITaskBoardWidgetModel implements IWidgetModel {
  ValueListenable<TaskBoardState> get state;

  void updateTitleDraft(String value);

  void updateSubjectDraft(String value);

  void selectFilter(TaskFilter filter);

  Future<void> reload();

  Future<void> addTask();

  Future<void> toggleTask(String id);

  Future<void> deleteTask(String id);
}

class TaskBoardWidgetModel extends WidgetModel<TaskBoardScreen, TaskBoardModel>
    implements ITaskBoardWidgetModel {
  TaskBoardWidgetModel(super.model);

  final ValueNotifier<TaskBoardState> _state = ValueNotifier(
    TaskBoardState.initial(),
  );

  @override
  ValueListenable<TaskBoardState> get state => _state;

  @override
  void initWidgetModel() {
    super.initWidgetModel();
    reload();
  }

  @override
  Future<void> reload() async {
    _state.value = _state.value.copyWith(isLoading: true, resetError: true);

    try {
      final tasks = await model.loadTasks();
      _state.value = _state.value.copyWith(
        tasks: tasks,
        isLoading: false,
        resetError: true,
      );
    } on Object catch (error, stackTrace) {
      onErrorHandle(error, stackTrace);
      _state.value = _state.value.copyWith(
        isLoading: false,
        errorMessage: 'Не удалось загрузить задачи',
      );
    }
  }

  @override
  void updateTitleDraft(String value) {
    _state.value = _state.value.copyWith(titleDraft: value, resetError: true);
  }

  @override
  void updateSubjectDraft(String value) {
    _state.value = _state.value.copyWith(subjectDraft: value, resetError: true);
  }

  @override
  void selectFilter(TaskFilter filter) {
    _state.value = _state.value.copyWith(filter: filter);
  }

  @override
  Future<void> addTask() async {
    final currentState = _state.value;

    if (!currentState.canAddTask) {
      return;
    }

    try {
      await model.addTask(
        title: currentState.titleDraft.trim(),
        subject: currentState.subjectDraft.trim(),
      );
      _state.value = currentState.copyWith(
        titleDraft: '',
        subjectDraft: '',
        resetError: true,
      );
      await reload();
    } on Object catch (error, stackTrace) {
      onErrorHandle(error, stackTrace);
      _state.value = currentState.copyWith(
        errorMessage: 'Не удалось добавить задачу',
      );
    }
  }

  @override
  Future<void> toggleTask(String id) async {
    try {
      await model.toggleTask(id);
      await reload();
    } on Object catch (error, stackTrace) {
      onErrorHandle(error, stackTrace);
      _state.value = _state.value.copyWith(
        errorMessage: 'Не удалось обновить задачу',
      );
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      await model.deleteTask(id);
      await reload();
    } on Object catch (error, stackTrace) {
      onErrorHandle(error, stackTrace);
      _state.value = _state.value.copyWith(
        errorMessage: 'Не удалось удалить задачу',
      );
    }
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }
}
