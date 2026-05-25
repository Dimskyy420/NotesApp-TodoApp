import 'package:flutter/material.dart';
import 'package:todo_app/models/Todolist_model.dart';

class TodolistController extends ChangeNotifier {
  List<TodolistModel> todoList = [
    TodolistModel(TaskTitle: 'Testing 1', TaskBody: 'hanya untuk test'),
    TodolistModel(TaskTitle: 'Testing 2', TaskBody: 'hanya untuk test', TaskComplete: true),
    TodolistModel(TaskTitle: 'Testing 3', TaskBody: 'hanya untuk test'),
  ];

  void addTodo(String title, String body) {
    todoList.add(TodolistModel(TaskTitle: title, TaskBody: body));
    notifyListeners();
  }

  void editTodo(int index, String title, String body) {
    todoList[index].TaskTitle = title;
    todoList[index].TaskBody = body;
    notifyListeners();
  }

  void toggleComplete(bool? value, int index) {
    todoList[index].TaskComplete = value ?? false;
    notifyListeners();
  }
  void deleteTodo(int index) {
  todoList.removeAt(index);
  notifyListeners();
}
}