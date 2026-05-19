import 'package:flutter/material.dart';
import 'package:todo_clean/models/task_models.dart';
import 'package:todo_clean/services/task_service.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading; // Para mostrar um Spinner na tela

  // Carregar do Backend
  Future<void> fetchTasks() async {
    _isLoading = true;
    notifyListeners();
    //tenta carregar a lista se der erro mostra o erro
    try {
      _tasks = await TaskService.getTasks();
    } catch (e) {
      print("Erro ao carregar: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addTask(String title, String description) async {
    //chama o serviço para salvar no backend
    if (title.isEmpty) {
      return;
    }
    try {
      final novo = await TaskService.addTask(title, description);
      _tasks.add(novo);
      notifyListeners();
    } catch (e) {
      print("Erro ao salvar: $e");
    }
  }

  // Deletar no Backend
  void deleteTask(int id) async {
    try {
      await TaskService.deleteTask(id);
      _tasks.removeWhere((t) => t.id == id);
      notifyListeners();
    } catch (e) {
      print("Erro ao deletar: $e");
    }
  }

  void updateTask(int id, String newTitle, String newDescription) async {
    
   
      try {
        final taskAtualizada = await TaskService.updateTask(id, newTitle, newDescription);
        final index = _tasks.indexWhere((t) => t.id == id);
       if(index != -1){
          _tasks[index] = taskAtualizada;
        notifyListeners();
       }
      } catch (e) {
        print("Erro ao sincronizar atualizações: $e");
      }
    
  }

  void isDone(int id) async {
    // 1. Encontra a tarefa localmente
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final newStatus = !_tasks[index].isDone;

      // 2. Atualização Otimista: Muda na UI primeiro para ser rápido
      _tasks[index].isDone = newStatus;
      notifyListeners();

      try {
        // 3. Tenta salvar no backend
        await TaskService.updateTaskStatus(id, newStatus);
      } catch (e) {
        // 4. Se der erro no servidor, reverte a mudança na UI
        _tasks[index].isDone = !newStatus;
        notifyListeners();
        print("Erro ao sincronizar status: $e");
      }
    }
  }
}
