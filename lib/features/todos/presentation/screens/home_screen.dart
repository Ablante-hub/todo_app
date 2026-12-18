import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/todos_provider.dart';
import '../widgets/add_todo_dialog.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _openAddTodoDialog(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<NewTodoInput>(
      context: context,
      builder: (context) => const AddTodoDialog(),
    );

    if (result != null) {
      ref.read(todosProvider.notifier).addTodo(
            title: result.title,
            description: result.description,
          );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: todos.isEmpty
          ? const Center(child: Text('No to-do items yet. Tap + to add one.'))
          : ListView.separated(
              itemCount: todos.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: item.isCompleted,
                    onChanged: (_) => ref
                        .read(todosProvider.notifier)
                        .toggleCompleted(item.id),
                  ),
                  title: Text(
                    item.title,
                    style: TextStyle(
                      decoration:
                          item.isCompleted ? TextDecoration.lineThrough : null,
                      color: item.isCompleted
                          ? colorScheme.onSurfaceVariant
                          : colorScheme.onSurface,
                    ),
                  ),
                  subtitle: item.description.isNotEmpty
                      ? Text(
                          item.description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )
                      : null,
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Delete',
                    onPressed: () {
                      final removed = ref
                          .read(todosProvider.notifier)
                          .deleteTodo(item.id);
                      if (removed == null) return;

                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text('Deleted "${removed.title}"'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                ref
                                    .read(todosProvider.notifier)
                                    .restoreTodo(removed);
                              },
                            ),
                          ),
                        );
                    },
                  ),
                  onTap: () => context.push('/todos/${item.id}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddTodoDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
