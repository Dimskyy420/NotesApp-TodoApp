import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todo_app/models/Todolist_model.dart';

class TodolistController extends ChangeNotifier {
  List<TodolistModel> todoList = [];
  final String baseUrl='http://10.0.2.2:8000/api/notes';

  Future<void> fetchNotes() async{
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode==200){
      final List data =jsonDecode(response.body);
      todoList=data.map((json)=> TodolistModel.fromJson(json)).toList();
      notifyListeners();
    }
  }

  Future<void>addTodo(String title, String body) async {
    final response= await http.post(Uri.parse(baseUrl),
    headers: {'Content-Type': 'application/json'},
    body:jsonEncode({'title': title, 'body':body, 'is_complete':false}),
    );
   if (response.statusCode==201){
    fetchNotes();
   }
  }

  Future<void> editTodo(int index, String title, String body) async {
    final note= todoList[index];
    final response= await http.put(
      Uri.parse('$baseUrl/${note.id}'),
    headers: {'Content-Type': 'application/json'},
    body:jsonEncode({'title': title, 'body':body, 'is_complete':note.TaskComplete}),
    );
   if (response.statusCode==200){
    fetchNotes();
   }
  }

  void toggleComplete(bool? value, int index) async{
   final note=todoList[index];
   final response= await http.put(
     Uri.parse('$baseUrl/${note.id}'),
    headers: {'Content-Type': 'application/json'},
    body:jsonEncode({'title':note.TaskTitle, 'body':note.TaskBody, 'is_complete': value}),
   );
    if (response.statusCode == 200) {
      fetchNotes();
    }
  }
  void deleteTodo(int index) async {
final note=todoList[index];
   final response= await http.delete(
     Uri.parse('$baseUrl/${note.id}')
   );
    if (response.statusCode == 200) {
      fetchNotes();
    }
}
}