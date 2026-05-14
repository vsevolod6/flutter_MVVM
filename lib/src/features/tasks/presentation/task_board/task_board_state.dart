import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';

enum TaskFilter {
  all,
  active,
  completed;

  String get title {
    return switch (this) {
      TaskFilter.all => 'Все',
      TaskFilter.active => 'В работе',
      TaskFilter.completed => 'Готово',
    };
  }
}

class TaskBoardState {
  const TaskBoardState({
    required this.tasks,
    required this.filter,
    required this.isLoading,
    required this.titleDraft,
    required this.subjectDraft,
    this.errorMessage,
  });

  factory TaskBoardState.initial() {
    return const TaskBoardState(
      tasks: [],
      filter: TaskFilter.all,
      isLoading: true,
      titleDraft: '',
      subjectDraft: '',
    );
  }

  final List<TaskItem> tasks;
  final TaskFilter filter;
  final bool isLoading;
  final String titleDraft;
  final String subjectDraft;
  final String? errorMessage;

  List<TaskItem> get visibleTasks {
    return switch (filter) {
      TaskFilter.all => tasks,
      TaskFilter.active =>
        tasks.where((task) => !task.isCompleted).toList(growable: false),
      TaskFilter.completed =>
        tasks.where((task) => task.isCompleted).toList(growable: false),
    };
  }

  int get completedCount => tasks.where((task) => task.isCompleted).length;

  int get activeCount => tasks.length - completedCount;

  bool get canAddTask => titleDraft.trim().isNotEmpty;

  TaskBoardState copyWith({
    List<TaskItem>? tasks,
    TaskFilter? filter,
    bool? isLoading,
    String? titleDraft,
    String? subjectDraft,
    String? errorMessage,
    bool resetError = false,
  }) {
    return TaskBoardState(
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
      titleDraft: titleDraft ?? this.titleDraft,
      subjectDraft: subjectDraft ?? this.subjectDraft,
      errorMessage: resetError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
