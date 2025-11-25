import 'package:flutter/foundation.dart';
import 'package:mini_task_app/models/task.dart';
import 'package:mini_task_app/repositories/task_repository.dart';

enum TaskFilter { all, pending, completed }

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repo;
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;
  TaskFilter _filter = TaskFilter.all;

  final Set<int> _selectedTaskIds = {};
  TaskProvider(this._repo);

  List<Task> get allTasks => _tasks;
  List<Task> get tasks {
    switch (_filter) {
      case TaskFilter.pending:
        return _tasks.where((t) => !t.isCompleted).toList();
      case TaskFilter.completed:
        return _tasks.where((t) => t.isCompleted).toList();
      case TaskFilter.all:
        return _tasks;
    }
  }

  bool get isLoading => _isLoading;
  String? get error => _error;
  TaskFilter get filter => _filter;
  bool get isSelectionMode => _selectedTaskIds.isNotEmpty;
  Set<int> get selectedTaskIds => _selectedTaskIds;

  Future<void> loadTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _tasks = await _repo.fetchAll();
    } catch (e) {
      _error = 'Failed to load tasks';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addTask(Task task) async {
    final inserted = await _repo.add(task);
    _tasks.add(inserted);
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await _repo.update(task);
    final idx = _tasks.indexWhere((t) => t.id == task.id);
    if (idx != -1) {
      _tasks[idx] = task;
      notifyListeners();
    } else {
      await loadTasks();
    }
  }

  Future<void> deleteTask(int id) async {
    await _repo.delete(id);
    _tasks.removeWhere((t) => t.id == id);
    _selectedTaskIds.remove(id);
    notifyListeners();
  }

  Future<void> toggleCompletion(Task task) async {
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    await updateTask(updated);
  }

  void setFilter(TaskFilter f) {
    _filter = f;
    notifyListeners();
  }

  /// Toggle a task's selection (used for long-press and tapping while in selection mode)
  void toggleSelection(Task task) {
    final id = task.id;
    if (id == null) return;
    if (_selectedTaskIds.contains(id)) {
      _selectedTaskIds.remove(id);
    } else {
      _selectedTaskIds.add(id);
    }
    notifyListeners();
  }

  void clearSelection() {
    if (_selectedTaskIds.isEmpty) return;
    _selectedTaskIds.clear();
    notifyListeners();
  }

  Future<void> deleteSelectedTasks() async {
    if (_selectedTaskIds.isEmpty) return;

    final idsToDelete = List<int>.from(_selectedTaskIds);

    _isLoading = true;
    notifyListeners();

    try {
      for (final id in idsToDelete) {
        try {
          await _repo.delete(id);
          _tasks.removeWhere((t) => t.id == id);
          _selectedTaskIds.remove(id);
        } catch (e) {
          if (kDebugMode) {
            print('Failed to delete task $id: $e');
          }
        }
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
