import 'package:mini_task_app/models/task.dart';
import 'package:mini_task_app/services/local/task_db.dart';

class TaskRepository {
  final TaskDB _db = TaskDB();

  Future<List<Task>> fetchAll() => _db.getAllTasks();

  Future<Task> add(Task task) => _db.insertTask(task);

  Future<int> update(Task task) => _db.updateTask(task);

  Future<int> delete(int id) => _db.deleteTask(id);
}
