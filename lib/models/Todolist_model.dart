class TodolistModel {
  final String id;
  String TaskTitle;
  String TaskBody;
  bool TaskComplete;

  TodolistModel({
    String? id,
    required this.TaskTitle,
    required this.TaskBody,
    this.TaskComplete = false,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();
}