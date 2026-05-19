import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_clean/models/task_models.dart';

class TaskService {
  static const String baseUrl = 'http://10.0.2.2:3020';

  // Tornei static para facilitar o acesso
  static Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse('$baseUrl/tasks'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      // Aqui passamos o Map direto para o Task.fromJson
      return data.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception('Erro ao buscar tasks');
    }
  }

  static Future<Task> addTask(String title, String description) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"title": title, "description": description}),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return Task.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao adicionar');
    }
  }

  static Future<void> deleteTask(int id) async {
    // Usando o ID como int para bater com o modelo
    final response = await http.delete(Uri.parse('$baseUrl/tasks/$id'));
    if (response.statusCode != 200) {
      throw Exception('Erro ao deletar');
    }
  }

  static Future<Task> updateTask(int id, String title,  String description) async {
    final response = await http.put(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"title": title, "description": description}),
    );

    if (response.statusCode == 200) {
      return Task.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Erro ao editar task');
    }
  }
  

  static Future<void> updateTaskStatus(int id, bool isDone) async {
    final response = await http.patch(
      // Usamos PATCH para atualizações parciais
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"isDone": isDone}),
    );

    if (response.statusCode != 200) {
      throw Exception('Erro ao atualizar status no servidor');
    }
  }
}
