class Todo {
  final String id;
  String title;
  String? description;
  bool isDone;
  final DateTime createdAt;
  DateTime updatedAt;

  Todo({
    required this.id,
    required this.title,
    this.description,
    this.isDone = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  void toggleDone() {
    isDone = !isDone;
    updatedAt = DateTime.now();
  }

  void update({String? title, String? description}) {
    if (title != null) this.title = title;
    if (description != null) this.description = description;
    updatedAt = DateTime.now();
  }
}
