import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:todo_app/controllers/Todolist_controller.dart';
import 'package:todo_app/views/createMenu.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHomePage> {
  final TodolistController _controller = TodolistController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
    _controller.fetchNotes(); 
  }

  void _navigateToCreate() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateMenu(
          onSave: (title, body) {
            _controller.addTodo(title, body);
          },
        ),
      ),
    );
  }

  void _navigateToEdit(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateMenu(
          initialTitle: _controller.todoList[index].TaskTitle,
          initialBody: _controller.todoList[index].TaskBody,
          onSave: (title, body) {
            _controller.editTodo(index, title, body);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreate,
        backgroundColor: const Color.fromARGB(31, 26, 21, 21),
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 40, left: 20),
              child: Text(
                'Notes',
                style: TextStyle(fontSize: 50, color: Colors.white),
              ),
            ),
            _Greeting('Dimas'),
            SizedBox(height: 10),
            MasonryGridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 15),
              gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              itemCount: _controller.todoList.length,
              itemBuilder: (context, index) => Dismissible(
               key: Key(_controller.todoList[index].id.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (direction) {
                  _controller.deleteTodo(
                    index,
                  ); // notifyListeners handles the rebuild
                },
                child: _TodoTile(
                  _controller.todoList[index].TaskTitle,
                  _controller.todoList[index].TaskComplete,
                  _controller.todoList[index].TaskBody,
                  (val) => _controller.toggleComplete(val, index),
                  () => _navigateToEdit(index),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _TodoTile(
  String TaskTitle,
  bool TaskComplete,
  String TaskBody,
  void Function(bool?) onChanged,
  void Function() onTap,
) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(value: TaskComplete, onChanged: onChanged),
                Flexible(
                  child: Text(
                    TaskTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      decoration: TaskComplete
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: Text(
                TaskBody,
                maxLines: 10,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey,
                  decoration: TaskComplete
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _Greeting(String User) {
  return Padding(
    padding: const EdgeInsets.only(top: 15, left: 20),
    child: Text(
      'Hello, $User',
      style: TextStyle(color: Colors.white, fontSize: 18),
    ),
  );
}
