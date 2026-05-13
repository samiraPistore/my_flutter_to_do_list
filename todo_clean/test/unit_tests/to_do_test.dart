import 'package:flutter_test/flutter_test.dart';
import 'package:todo_clean/controllers/task_controller.dart';
import 'package:todo_clean/models/task_models.dart';

void main() {
  test('A model Task deve iniciar isDone como false por padrao', () {
    final task = Task(id: 123, title: 'Teste', description: 'Desc');
    expect(task.isDone, false);
  });

  group('TaskProvider Tests', () {
    
    test('Deve adicionar uma tarefa à lista', () {
      final provider = TaskProvider();

      // Ajustado: seu provider recebe String, não o objeto Task
      provider.addTask('Nova Tarefa', 'Descrição da tarefa');

      expect(provider.tasks.length, 1);
      expect(provider.tasks.first.title, 'Nova Tarefa');
    });

    test('Não deve adicionar tarefa se o título for vazio', () {
      final provider = TaskProvider();
      
      provider.addTask('   ', 'Descrição'); // Espaços vazios

      expect(provider.tasks.isEmpty, true);
    });

    test('Deve alternar o status isDone de uma tarefa', () {
      final provider = TaskProvider();
      provider.addTask('Tarefa 1', 'Desc');
      
      // Como o id é gerado pelo timestamp no provider, pegamos o id da task criada
      final idCriado = provider.tasks.first.id;

      // Ação: Chama o método isDone do seu Provider
      provider.isDone(idCriado);

      expect(provider.tasks.first.isDone, true);

      // Ação: Chama de novo para desmarcar
      provider.isDone(idCriado);
      expect(provider.tasks.first.isDone, false);
    });

    test('Deve deletar uma tarefa da lista', () {
      final provider = TaskProvider();
      provider.addTask('Deletar me', 'Desc');
      final id = provider.tasks.first.id;

      provider.deleteTask(id);

      expect(provider.tasks.isEmpty, true);
    });
  });
}