class TaskModel {
  String title;
  String description;
  String priority;
  bool isDone;

  TaskModel({
    required this.title,
    required this.description,
    required this.priority,
    this.isDone = false,
  });
}
