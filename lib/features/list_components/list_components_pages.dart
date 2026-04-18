import 'package:flutter/material.dart';

import '../../models/exercise_models.dart';

class ShoppingListExercisePage extends StatefulWidget {
  const ShoppingListExercisePage({super.key});

  @override
  State<ShoppingListExercisePage> createState() =>
      _ShoppingListExercisePageState();
}

class _ShoppingListExercisePageState extends State<ShoppingListExercisePage> {
  final TextEditingController _itemController = TextEditingController();
  final List<ShoppingItem> _items = [];

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  void _addItem() {
    final text = _itemController.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _items.add(ShoppingItem(name: text));
      _itemController.clear();
    });
  }

  void _toggleBought(int index, bool? value) {
    setState(() {
      _items[index] = _items[index].copyWith(bought: value ?? false);
    });
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _itemController,
            decoration: InputDecoration(
              labelText: 'Adicionar item',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: _addItem,
                icon: const Icon(Icons.add),
              ),
            ),
            onSubmitted: (_) => _addItem(),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: _items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = _items[index];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: item.bought,
                      onChanged: (value) => _toggleBought(index, value),
                    ),
                    title: Text(
                      item.name,
                      style: TextStyle(
                        decoration: item.bought
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () => _removeItem(index),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DailyTasksExercisePage extends StatefulWidget {
  const DailyTasksExercisePage({super.key});

  @override
  State<DailyTasksExercisePage> createState() => _DailyTasksExercisePageState();
}

class _DailyTasksExercisePageState extends State<DailyTasksExercisePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final List<DailyTask> _tasks = [];
  bool _done = false;
  TaskPriority _priority = TaskPriority.media;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _priorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.baixa:
        return 'Baixa';
      case TaskPriority.media:
        return 'Media';
      case TaskPriority.alta:
        return 'Alta';
    }
  }

  void _addTask() {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    if (title.isEmpty || description.isEmpty) {
      return;
    }

    setState(() {
      _tasks.insert(
        0,
        DailyTask(
          title: title,
          description: description,
          done: _done,
          priority: _priority,
        ),
      );
      _titleController.clear();
      _descriptionController.clear();
      _done = false;
      _priority = TaskPriority.media;
    });
  }

  void _toggleTaskDone(int index, bool? value) {
    final task = _tasks[index];
    setState(() {
      _tasks[index] = DailyTask(
        title: task.title,
        description: task.description,
        done: value ?? false,
        priority: task.priority,
      );
    });
  }

  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Nome da tarefa',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _descriptionController,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'Descricao curta',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _done,
            onChanged: (value) => setState(() => _done = value ?? false),
            title: const Text('Tarefa concluida'),
          ),
          const SizedBox(height: 8),
          const Text(
            'Prioridade',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          RadioListTile<TaskPriority>(
            value: TaskPriority.baixa,
            groupValue: _priority,
            onChanged: (value) => setState(() => _priority = value!),
            title: const Text('Baixa'),
          ),
          RadioListTile<TaskPriority>(
            value: TaskPriority.media,
            groupValue: _priority,
            onChanged: (value) => setState(() => _priority = value!),
            title: const Text('Media'),
          ),
          RadioListTile<TaskPriority>(
            value: TaskPriority.alta,
            groupValue: _priority,
            onChanged: (value) => setState(() => _priority = value!),
            title: const Text('Alta'),
          ),
          FilledButton.icon(
            onPressed: _addTask,
            icon: const Icon(Icons.add_task),
            label: const Text('Adicionar tarefa'),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: _tasks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final task = _tasks[index];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: task.done,
                      onChanged: (value) => _toggleTaskDone(index, value),
                    ),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.done
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: Text(
                      '${task.description}\nPrioridade: ${_priorityLabel(task.priority)}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      onPressed: () => _removeTask(index),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class QuickNotesExercisePage extends StatefulWidget {
  const QuickNotesExercisePage({super.key});

  @override
  State<QuickNotesExercisePage> createState() => _QuickNotesExercisePageState();
}

class _QuickNotesExercisePageState extends State<QuickNotesExercisePage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final List<NoteItem> _notes = [];

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _addNote() {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    if (title.isEmpty || content.isEmpty) {
      return;
    }

    setState(() {
      _notes.insert(0, NoteItem(title: title, content: content));
      _titleController.clear();
      _contentController.clear();
    });
  }

  void _showNoteContent(NoteItem note) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(note.title),
          content: SingleChildScrollView(child: Text(note.content)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Titulo da nota',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _contentController,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Conteudo',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _addNote,
            icon: const Icon(Icons.save),
            label: const Text('Salvar nota'),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: _notes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Card(
                  child: ListTile(
                    title: Text(note.title),
                    subtitle: const Text('Toque para ver o conteudo completo'),
                    leading: const Icon(Icons.sticky_note_2_outlined),
                    onTap: () => _showNoteContent(note),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
