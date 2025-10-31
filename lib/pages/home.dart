import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo/models/todo.model.dart';
import 'package:todo/providers/todo_notifier.dart';
import 'package:todo/widgets/new_todo.widget.dart';
import 'package:todo/widgets/todo.widget.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  @override
  Widget build(BuildContext context) {
    List<Todo> todos = ref.watch(todoProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("TO DO"),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.brush_outlined, size: 27),
            tooltip: 'Clear',
            color: Colors.white,
            onPressed: () {
              ref.read(todoProvider.notifier).clear();
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(30, 15, 30, 15),
        child: ListView.builder(
          itemBuilder: (context, index) => ToDo(todo: todos[index]),
          itemCount: todos.length,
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
