class Task {
  final int? id;
  final String title;
  final String description;
  final int isComplete; // 0 = Not Completed, 1 = Completed

  // Constructor
  Task({
    this.id,
    required this.title,
    required this.description,
    this.isComplete = 0,
  });

  // Convert a Task
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isComplete': isComplete,
    };
  }

  // Create a Task
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      isComplete: map['isComplete'],
    );
  }

  // Create a copy
  Task copyWith({
    int? id,
    String? title,
    String? description,
    int? isComplete,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isComplete: isComplete ?? this.isComplete,
    );
  }

  // Check if task is completed
  bool get completed => isComplete == 1;

  @override
  String toString() {
    return 'Task{id: $id, title: $title, description: $description, isComplete: $isComplete}';
  }
}
