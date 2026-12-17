import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/todos_provider.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({required this.todoId, super.key});

  final String todoId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final item = todos.where((t) => t.id == todoId).firstOrNull;
    final textTheme = Theme.of(context).textTheme;

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('To-do item not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('To-Do Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.title,
              style: textTheme.headlineSmall?.copyWith(
                decoration:
                    item.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item.description.isNotEmpty
                  ? item.description
                  : 'No description provided.',
              style: textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
