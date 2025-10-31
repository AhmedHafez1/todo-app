import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo/models/todo.model.dart';
import 'package:todo/providers/todo_notifier.dart';

class ToDo extends ConsumerWidget {
  final Todo todo;

  const ToDo({super.key, required this.todo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Dismissible(
        key: Key(todo.id),
        onDismissed: (direction) {
          ref.read(todoProvider.notifier).remove(todo);
        },
        direction: DismissDirection.startToEnd,
        background: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          child: Row(
            children: [
              Checkbox(
                value: todo.done,
                onChanged: (value) {
                  ref.read(todoProvider.notifier).toggleDone(todo.id);
                },
              ),
              Text(todo.text),
            ],
          ),
        ),
      ),
    );
  }
}
