import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo/models/todo.model.dart';
import 'package:todo/providers/todo_notifier.dart';

class NewTodo extends ConsumerWidget {
  final _controller = TextEditingController();

  NewTodo({super.key});

  void addTodo(WidgetRef ref) {
    ref
        .read(todoProvider.notifier)
        .add(Todo(id: DateTime.now().toString(), text: _controller.text));
    _controller.clear();
    Navigator.pop(ref.context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: Text(
        "Add a new todo",
        style: TextStyle(color: Theme.of(context).primaryColor),
      ),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.edit, color: Theme.of(context).primaryColor),
          hintText: "Enter a Todo",
          hintStyle: const TextStyle(color: Colors.grey),
          fillColor: Colors.grey[200],
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            gapPadding: 10,
            borderSide: BorderSide.none,
          ),
        ),
        onSubmitted: (value) {
          addTodo(ref);
        },
      ),
      actions: [
        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.grey[200],
            foregroundColor: Theme.of(context).primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel"),
        ),
        TextButton(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: Theme.of(context).primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text("Add"),
          onPressed: () => addTodo(ref),
        ),
      ],
    );
  }
}
