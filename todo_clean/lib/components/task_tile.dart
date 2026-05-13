import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/controllers/task_controller.dart';
import 'package:todo_clean/models/task_models.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;
  final VoidCallback onToggle; // Adicione isso

  const TaskTile({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onToggle,
  });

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
          leading: Checkbox(value: task.isDone, onChanged: (_) => onToggle),
          title: Text(
            task.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(task.description),
          trailing: IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete,
              color: const Color.fromARGB(255, 197, 67, 58),
            ),
          ),
        ),
      ),
    );
  }
}
