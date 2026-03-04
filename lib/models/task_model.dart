class Task {
  String? id;
  String? userId;
  String title;
  String category;
  String priority;
  bool isCompleted;
  DateTime? dueDate;
  String description;

  Task({
    this.id,
    this.userId,
    required this.title,
    required this.category,
    required this.priority,
    this.isCompleted = false,
    this.dueDate,
    this.description = "",
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'title': title,
      'category': category,
      'priority': priority,
      'isCompleted': isCompleted,
      'dueDate': dueDate?.toIso8601String(),
      'description': description,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map, {String? docId}) {
    return Task(
      id: docId ?? map['id'],
      userId: map['userId'],
      title: map['title'] ?? "",
      category: map['category'] ?? "Personal",
      priority: map['priority'] ?? "Medium",
      isCompleted: map['isCompleted'] ?? false,
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
      description: map['description'] ?? "",
    );
  }
}
