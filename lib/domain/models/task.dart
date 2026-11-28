/// Tugas kuliah. Semua field `final`, perubahan lewat [copyWith].
class Task {
  final int id;
  final String title;
  final String courseName;
  final DateTime dueDate;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    required this.courseName,
    required this.dueDate,
    this.isDone = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as int,
      title: json['title'] as String,
      courseName: json['course_name'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      isDone: json['is_done'] as bool? ?? false,
    );
  }

  Task copyWith({
    String? title,
    String? courseName,
    DateTime? dueDate,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      courseName: courseName ?? this.courseName,
      dueDate: dueDate ?? this.dueDate,
      isDone: isDone ?? this.isDone,
    );
  }
}
