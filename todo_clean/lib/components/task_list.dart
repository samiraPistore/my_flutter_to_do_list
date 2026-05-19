import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/components/task_tile.dart';
import 'package:todo_clean/controllers/task_controller.dart' show TaskProvider;

class TaskList extends StatelessWidget {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>(); //chamando provider

    final tasks = provider.tasks.reversed.toList();

    return Expanded(
      child: tasks.isEmpty
          ? Center(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    'Nenhuma tarefa cadastrada!',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                // Se a largura for pequena (telemóvel em pé), usamos ListView
                if (constraints.maxWidth < 600) {
                  return ListView.builder(
                    itemCount: tasks.length,
                    // Dentro do seu ListView.builder ou GridView.builder no task_list.dart:
                    itemBuilder: (context, index) {
                      final task = tasks[index];
    
                      return TaskTile(
                        task: task,
                        // Definindo a função de deletar aqui:
                        onDelete: () => provider.deleteTask(task.id),
                        // Definindo a função de toggle aqui:
                        onToggle: () => provider.isDone(task.id),
                        onEdit: (newTitle, newDescription) => provider.updateTask(task.id, newTitle, newDescription),
                      );
                    },
                  );
                } else {
                  // Se a largura for grande (Tablet ou Landscape), usamos GridView
                  return GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent:
                          400, // Cada "card" terá no máximo 400px de largura
                      mainAxisSpacing: 10, // Espaço vertical entre cards
                      crossAxisSpacing: 10, // Espaço horizontal entre cards
                      childAspectRatio:
                          2.5, // Ajusta a proporção (altura vs largura) do card
                    ),
                    itemCount: tasks.length,
                    // Dentro do seu ListView.builder ou GridView.builder no task_list.dart:
                    itemBuilder: (context, index) {
                      final task = tasks[index];
    
                      return TaskTile(
                        task: task,
                        // Definindo a função de deletar aqui:
                        onDelete: () => provider.deleteTask(task.id),
                        // Definindo a função de toggle aqui:
                        onToggle: () => provider.isDone(task.id),
                        onEdit: (newTitle, newDescription) => provider.updateTask(task.id, newTitle, newDescription),
                      );
                    },
                  );
                }
              },
            ),
    );
  }
}
