import 'package:flutter/material.dart';
import 'package:todo_clean/models/task_models.dart';

class TaskProvider with ChangeNotifier {
  //lista tarefas 
  final List<Task> _tasks = [];
  //pegar tarefas
  List<Task> get tasks => _tasks;

  //função adicionar tarefa
  void addTask(String title, String description) {
    //verifica se cmpo está vazio
    if (title.trim().isEmpty) return;

    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,//cria id
      title: title,
      description: description,

    );

    _tasks.add(newTask); //adiciona a nova tarefa na lista

    notifyListeners(); //notifica outros elementos
  }

  //função para deletar tarefa com base no id
  void deleteTask(int id) {
    _tasks.removeWhere(
      (task) => task.id == id,
    );
    notifyListeners();
  }
  
  //função para mudar tarefa para concluido
  void isDone(int id){
    final task=_tasks.firstWhere(
      (t) => t.id ==id
    );
    task.isDone = !task.isDone;
    notifyListeners();
  }
}