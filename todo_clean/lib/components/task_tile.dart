import 'package:flutter/material.dart';
import 'package:todo_clean/models/task_models.dart';

class TaskTile extends StatefulWidget {
  final Task task;
  final VoidCallback onDelete;
  final VoidCallback onToggle;
  final Function(String, String) onEdit; // Adicione isso

  const TaskTile({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onToggle,
    required this.onEdit,
  });

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {
  void _showEditModal(BuildContext context) {
    final titleController = TextEditingController(text: widget.task.title);
    final descripController = TextEditingController(text: widget.task.description);
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Editar task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(label: Text('Title')),
                controller: titleController,
              ),
              TextField(
                decoration: InputDecoration(label: Text('Description')),
                controller: descripController,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('cancelar'),
            ),
            TextButton(
              onPressed: () {
                widget.onEdit(titleController.text, descripController.text);
                Navigator.pop(ctx);
              },
              child: Text('salvar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 3,
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          tileColor: Colors.white,
          leading: Checkbox(value: widget.task.isDone, onChanged: (_) => widget.onToggle()),
          title: Text(
            widget.task.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              decoration: widget.task.isDone
                  ? TextDecoration.lineThrough
                  : null, // Riscado se estiver pronto
              color: widget.task.isDone ? Colors.grey : Colors.black,
            ),
          ),
          subtitle: Text(widget.task.description),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _showEditModal(context),
                icon: Icon(Icons.edit, color: Theme.of(context).primaryColor),
              ),
              IconButton(
                onPressed: widget.onDelete,
                icon: Icon(
                  Icons.delete,
                  color: const Color.fromARGB(255, 197, 67, 58),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
