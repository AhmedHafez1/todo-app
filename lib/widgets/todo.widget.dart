import 'package:flutter/material.dart';
import 'package:todo/models/todo.model.dart';

class ToDo extends StatelessWidget {
  final Todo todo;

  const ToDo({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.all(Radius.circular(15)),
        ),
        child: Row(
          children: [
            Checkbox(value: todo.done, onChanged: (x) {}),
            Text(todo.text),
          ],
        ),
      ),
    );
  }
}
