import 'package:elementary/elementary.dart';
import 'package:flutter/material.dart';
import 'package:kt9/src/features/tasks/domain/entities/task_item.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_state.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/task_board_wm.dart';
import 'package:kt9/src/features/tasks/presentation/task_board/widgets/task_tile.dart';

class TaskBoardScreen extends ElementaryWidget<ITaskBoardWidgetModel> {
  const TaskBoardScreen({
    super.key,
    WidgetModelFactory<ITaskBoardWidgetModel> wmFactory =
        defaultTaskBoardWidgetModelFactory,
  }) : super(wmFactory);

  @override
  Widget build(ITaskBoardWidgetModel wm) {
    return ValueListenableBuilder<TaskBoardState>(
      valueListenable: wm.state,
      builder: (context, state, _) {
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(child: _Header(state: state)),
                      const SliverToBoxAdapter(child: SizedBox(height: 20)),
                      SliverToBoxAdapter(
                        child: _TaskComposer(
                          state: state,
                          onTitleChanged: wm.updateTitleDraft,
                          onSubjectChanged: wm.updateSubjectDraft,
                          onAddTask: wm.addTask,
                        ),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 20)),
                      SliverToBoxAdapter(
                        child: _TaskFilters(
                          selectedFilter: state.filter,
                          onFilterSelected: wm.selectFilter,
                        ),
                      ),
                      if (state.errorMessage != null)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: _ErrorBanner(
                              message: state.errorMessage!,
                              onRetry: wm.reload,
                            ),
                          ),
                        ),
                      const SliverToBoxAdapter(child: SizedBox(height: 16)),
                      if (state.isLoading)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (state.visibleTasks.isEmpty)
                        const SliverFillRemaining(
                          hasScrollBody: false,
                          child: _EmptyState(),
                        )
                      else
                        SliverList.separated(
                          itemBuilder: (context, index) {
                            final task = state.visibleTasks[index];

                            return TaskTile(
                              task: task,
                              onToggle: () => wm.toggleTask(task.id),
                              onDelete: () => wm.deleteTask(task.id),
                            );
                          },
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemCount: state.visibleTasks.length,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.state});

  final TaskBoardState state;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 720;

        return Flex(
          direction: isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Учебный трекер', style: textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text(
                    'Пример Flutter Web на чистой архитектуре, MVVM и Elementary.',
                    style: textTheme.bodyLarge?.copyWith(
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: isWide ? 24 : 0, height: isWide ? 0 : 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _MetricCard(
                  title: 'Всего',
                  value: state.tasks.length.toString(),
                  icon: Icons.assignment_outlined,
                  color: const Color(0xFF2563EB),
                ),
                _MetricCard(
                  title: 'В работе',
                  value: state.activeCount.toString(),
                  icon: Icons.pending_actions_outlined,
                  color: const Color(0xFFEA580C),
                ),
                _MetricCard(
                  title: 'Готово',
                  value: state.completedCount.toString(),
                  icon: Icons.check_circle_outline,
                  color: const Color(0xFF16A34A),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskComposer extends StatelessWidget {
  const _TaskComposer({
    required this.state,
    required this.onTitleChanged,
    required this.onSubjectChanged,
    required this.onAddTask,
  });

  final TaskBoardState state;
  final ValueChanged<String> onTitleChanged;
  final ValueChanged<String> onSubjectChanged;
  final VoidCallback onAddTask;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;

          return Flex(
            direction: isWide ? Axis.horizontal : Axis.vertical,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: isWide ? 2 : 0,
                child: TextFormField(
                  key: ValueKey('title-${state.titleDraft}'),
                  initialValue: state.titleDraft,
                  onChanged: onTitleChanged,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Задача',
                    prefixIcon: Icon(Icons.edit_note_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: isWide ? 12 : 0, height: isWide ? 0 : 12),
              Expanded(
                flex: isWide ? 1 : 0,
                child: TextFormField(
                  key: ValueKey('subject-${state.subjectDraft}'),
                  initialValue: state.subjectDraft,
                  onChanged: onSubjectChanged,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) =>
                      state.canAddTask ? onAddTask() : null,
                  decoration: const InputDecoration(
                    labelText: 'Предмет',
                    prefixIcon: Icon(Icons.school_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: isWide ? 12 : 0, height: isWide ? 0 : 12),
              SizedBox(
                height: 56,
                child: FilledButton.icon(
                  onPressed: state.canAddTask ? onAddTask : null,
                  icon: const Icon(Icons.add),
                  label: const Text('Добавить'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TaskFilters extends StatelessWidget {
  const _TaskFilters({
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final TaskFilter selectedFilter;
  final ValueChanged<TaskFilter> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<TaskFilter>(
      segments: TaskFilter.values
          .map(
            (filter) => ButtonSegment<TaskFilter>(
              value: filter,
              label: Text(filter.title),
            ),
          )
          .toList(growable: false),
      selected: {selectedFilter},
      onSelectionChanged: (selection) => onFilterSelected(selection.single),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.errorContainer,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ),
            TextButton(onPressed: onRetry, child: const Text('Повторить')),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.inbox_outlined, size: 48, color: Colors.grey.shade500),
        const SizedBox(height: 12),
        Text(
          'Задач в выбранном фильтре нет',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}

String formatDeadline(TaskItem task) {
  final day = task.deadline.day.toString().padLeft(2, '0');
  final month = task.deadline.month.toString().padLeft(2, '0');

  return '$day.$month.${task.deadline.year}';
}
