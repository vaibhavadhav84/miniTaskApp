enum Priority { low, medium, high }

class Task {
  final int? id;
  final String title;
  final String? description;
  final DateTime? dueDate;
  final Priority priority;
  final bool isCompleted;

  Task({
    this.id,
    required this.title,
    this.description,
    this.dueDate,
    this.priority = Priority.low,
    this.isCompleted = false,
  });

  Task copyWith({
    int? id,
    String? title,
    String? description,
    DateTime? dueDate,
    Priority? priority,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate?.toIso8601String(),
      'priority': priority.index,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> taskMap) {
    return Task(
      id: taskMap['id'] as int?,
      title: taskMap['title'] as String,
      description: taskMap['description'] as String?,
      dueDate: taskMap['dueDate'] != null
          ? DateTime.parse(taskMap['dueDate'])
          : null,
      priority: Priority.values[taskMap['priority'] as int],
      isCompleted: (taskMap['isCompleted'] as int) == 1,
    );
  }
}
