import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/todo_item.dart';

class TodosNotifier extends Notifier<List<TodoItem>> {
  @override
  List<TodoItem> build() => const [];

  void addTodo({required String title, String description = ''}) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final newItem = TodoItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
      description: description.trim(),
      isCompleted: false,
    );

    // Insert at index 0 so newly created items appear at the top
    state = [newItem, ...state];
  }

  void toggleCompleted(String id) {
    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(isCompleted: !item.isCompleted)
        else
          item,
    ];
  }

  void editTodo({
    required String id,
    required String title,
    String description = '',
  }) {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(title: trimmedTitle, description: description.trim())
        else
          item,
    ];
  }

  TodoItem? deleteTodo(String id) {
    final index = state.indexWhere((item) => item.id == id);
    if (index == -1) return null;
    final removed = state[index];
    state = [...state]..removeAt(index);
    return removed;
  }

  void restoreTodo(TodoItem item) {
    state = [item, ...state];
  }
}

final todosProvider = NotifierProvider<TodosNotifier, List<TodoItem>>(
  TodosNotifier.new,
);
