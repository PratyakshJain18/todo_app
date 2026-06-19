class TaskModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final bool isCompleted;
  final int priority;
  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.isCompleted,
    required this.priority,
  });

  factory TaskModel.fromJson(
      Map<String, dynamic> json,
      String id,
      ) {
    return TaskModel(
      id: id,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      isCompleted: json['isCompleted'] ?? false,
      priority: json['priority'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'isCompleted': isCompleted,
      'priority':priority,
    };
  }

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    bool? isCompleted,
    int? priority,

  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority?? this.priority,
    );
  }
}