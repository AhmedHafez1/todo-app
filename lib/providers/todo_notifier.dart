import 'package:flutter_riverpod/legacy.dart';
import 'package:todo/models/todo.model.dart';

class TodoNotifier extends StateNotifier<List<Todo>> {
  TodoNotifier()
    : super([
        Todo(id: DateTime.now().toString(), text: "Learn Flutter"),
        Todo(id: DateTime.now().toString(), text: "Learn Dart"),
      ]);

  void clear() {
    state = [];
  }

  void init(List<Todo> todos) {
    state = [...todos];
  }

  void add(Todo todo) {
    state = [...state, todo];
  }

  void remove(Todo todo) {
    state = state.where((t) => t.id != todo.id).toList();
  }

  void toggleDone(String id) {
    var todo = state.firstWhere((t) => t.id == id);
    todo.done = !todo.done;
    state = state.map((t) => t.id == id ? todo : t).toList();
  }
}

final todoProvider = StateNotifierProvider((ref) => TodoNotifier());
