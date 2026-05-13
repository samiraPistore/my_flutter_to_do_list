import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_clean/controllers/task_controller.dart';

class TaskForm extends StatefulWidget {
  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  //controllers para os campos de textos
  final nameController = TextEditingController();
  final descripController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.all(10),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              key: const Key('campo_adicionar_tarefa'),
              controller: nameController,
              decoration: InputDecoration(labelText: 'Task name'),
            ),
            SizedBox(height: 10),
            TextField(
              controller: descripController,
              decoration: InputDecoration(labelText: 'Task description'),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Theme.of(context).primaryColor, // Cor de fundo
                    foregroundColor: Colors.white, // Cor do texto e ícone
                    shadowColor: const Color.fromARGB(255, 101, 64, 251,), // Cor da sombra
                    elevation: 5, // Elevação
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        10,
                      ), // Bordas arredondadas
                    ),
                  ),
                  onPressed: () {
                    context.read<TaskProvider>().addTask(
                      nameController.text,
                      descripController.text,
                    );
                    nameController.clear();
                    descripController.clear();
                  },
                  child: Text('Salvar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
