class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.subject,
    required this.deadline,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String subject;
  final DateTime deadline;
  final bool isCompleted;

  TaskItem copyWith({
    String? id,
    String? title,
    String? subject,
    DateTime? deadline,
    bool? isCompleted,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      deadline: deadline ?? this.deadline,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
