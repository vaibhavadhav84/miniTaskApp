import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../models/task.dart';

class TaskApiService {
  static const String baseUrl =
      'https://6925c01082b59600d7250af6.mockapi.io/api/v1/tasks';

  Future<List<Task>> fetchTasks() async {
    final response = await http.get(Uri.parse('$baseUrl/tasks'));

    if (response.statusCode == 200) {
      final List list = json.decode(response.body);
      return list.map((item) => Task.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load tasks from API');
    }
  }

  Future<Task> createTask(Task task) async {
    final response = await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(task.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final jsonMap = json.decode(response.body);
      return Task.fromJson(jsonMap);
    } else {
      throw Exception('Failed to create task');
    }
  }

  Future<Task> updateTask(Task task) async {
    if (task.apiId == null) {
      throw Exception('Task has no apiId');
    }

    final response = await http.put(
      Uri.parse('$baseUrl/tasks/${task.apiId}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(task.toJson()),
    );

    if (response.statusCode == 200) {
      final jsonMap = json.decode(response.body);
      return Task.fromJson(jsonMap);
    } else {
      throw Exception('Failed to update task');
    }
  }

  Future<void> deleteTask(Task task) async {
    if (task.apiId == null) {
      return;
    }

    final response = await http.delete(
      Uri.parse('$baseUrl/tasks/${task.apiId}'),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete task');
    }
  }
}

