import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/controllers/task_controller.dart';

class TaskForm extends StatefulWidget {
  const TaskForm({
    super.key,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final titleController = TextEditingController();
  final descripController = TextEditingController();

  void _submitForm() {
    final title = titleController.text;
    final description = descripController.text;

    //Validação
    if (title.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, preencha o título'),
          backgroundColor: Color.fromARGB(255, 77, 89, 122),
        ),
      );
      return;
    }

    // Chama o Provider 
    context.read<TaskProvider>().addTask(title, description);

    // Feedback visual
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tarefa adicionada com sucesso!'), backgroundColor: Color.fromARGB(255, 77, 89, 122),),
    );

    //Limpeza
    titleController.clear();
    descripController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Task name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descripController,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) =>
                  _submitForm(), // Salva ao apertar "Concluir" no teclado
              decoration: const InputDecoration(labelText: 'Task description'),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    _submitForm();
                    FocusScope.of(context).unfocus();
                  }, // 
                  child: const Text('Salvar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
