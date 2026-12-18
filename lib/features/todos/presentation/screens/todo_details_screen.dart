import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/todos_provider.dart';

class TodoDetailsScreen extends ConsumerWidget {
  const TodoDetailsScreen({required this.todoId, super.key});

  final String todoId;

  Future<void> _openEditDialog(
    BuildContext context,
    WidgetRef ref, {
    required String id,
    required String currentTitle,
    required String currentDescription,
  }) async {
    final result = await showDialog<({String title, String description})>(
      context: context,
      builder: (context) => _EditTodoDialog(
        initialTitle: currentTitle,
        initialDescription: currentDescription,
      ),
    );

    if (result != null) {
      ref.read(todosProvider.notifier).editTodo(
            id: id,
            title: result.title,
            description: result.description,
          );
    }
  }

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
      appBar: AppBar(
        title: const Text('To-Do Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit',
            onPressed: () => _openEditDialog(
              context,
              ref,
              id: item.id,
              currentTitle: item.title,
              currentDescription: item.description,
            ),
          ),
        ],
      ),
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
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () => _openEditDialog(
                context,
                ref,
                id: item.id,
                currentTitle: item.title,
                currentDescription: item.description,
              ),
              child: const Text('Edit To-Do'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditTodoDialog extends StatefulWidget {
  const _EditTodoDialog({
    super.key,
    required this.initialTitle,
    required this.initialDescription,
  });

  final String initialTitle;
  final String initialDescription;

  @override
  State<_EditTodoDialog> createState() => _EditTodoDialogState();
}

class _EditTodoDialogState extends State<_EditTodoDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _descriptionController =
        TextEditingController(text: widget.initialDescription);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.of(context).pop((
        title: _titleController.text,
        description: _descriptionController.text,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit To-Do'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleController,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Title *'),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? 'Title is required'
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
