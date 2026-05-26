class TodolistModel {
  final int? id;
  String TaskTitle;
  String TaskBody;
  bool TaskComplete;

  TodolistModel({
    this.id,
    required this.TaskTitle,
    required this.TaskBody,
    this.TaskComplete = false,
  });

   factory TodolistModel.fromJson(Map<String, dynamic> json) {
    return TodolistModel(
      id: json['id'],
      TaskTitle: json['title'],
      TaskBody: json['body'],
      TaskComplete: json['is_complete'] == 1 || json['is_complete'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': TaskTitle,
      'body': TaskBody,
      'is_complete': TaskComplete,
    };
  }
}