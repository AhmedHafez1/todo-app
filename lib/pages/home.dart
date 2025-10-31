import 'package:flutter/material.dart';
import 'package:todo/models/todo.model.dart';
import 'package:todo/widgets/new_todo.widget.dart';
import 'package:todo/widgets/todo.widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TO DO")),
      body: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(30, 15, 30, 15),
        child: ListView(
          children: [
            ToDo(
              todo: Todo(id: '1', text: 'Learn Flutter'),
            ),
            ToDo(
              todo: Todo(id: '2', text: 'Learn Angular'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(context: context, builder: (context) => NewTodo());
        },
      ),
    );
  }
}
