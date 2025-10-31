import 'package:flutter/material.dart';

class NewTodo extends StatelessWidget {
  final _controller = TextEditingController();

  NewTodo({super.key});

  @override
  Widget build(BuildContext context) {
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
          Navigator.pop(context);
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
          onPressed: () => Navigator.pop(context, _controller.text),
        ),
      ],
    );
  }
}
