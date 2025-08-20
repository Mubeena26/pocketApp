import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:pocket_task_project/data/repository/task_repository.dart';
import 'package:uuid/uuid.dart';

import '../data/models/task_model.dart';

enum TaskFilter { all, active, done }

class TaskViewModel extends ChangeNotifier {
  final TaskRepository _repository;
  TaskViewModel(this._repository);

  final _uuid = const Uuid();
  List<Task> _tasks = [];
  String _searchQuery = '';
  TaskFilter _filter = TaskFilter.all;
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  void validateTask(String value) {
    if (value.trim().isEmpty) {
      _errorMessage = "Task title cannot be empty";
    } else {
      _errorMessage = null;
    }
    notifyListeners();
  }

  Future<void> restoreTask(Task task) async {
    _tasks = await _repository.addTask(task);
    notifyListeners();
  }

  // Exposed state
  List<Task> get tasks => _applyFilters();
  TaskFilter get filter => _filter;
  String get searchQuery => _searchQuery;

  /// Load tasks from storage
  Future<void> loadTasks() async {
    _tasks = await _repository.loadTasks();
    notifyListeners();
  }

  /// Add a task
  Future<void> addTask(String title) async {
    if (title.trim().isEmpty) return;
    final newTask = Task(
      id: _uuid.v4(),
      title: title,
      done: false,
      createdAt: DateTime.now(),
    );
    _tasks = await _repository.addTask(newTask);
    notifyListeners();
  }

  /// Toggle done
  Future<void> toggleTask(String id) async {
    _tasks = await _repository.toggleTask(id);
    notifyListeners();
  }

  /// Delete
  Future<void> deleteTask(String id) async {
    _tasks = await _repository.deleteTask(id);
    notifyListeners();
  }

  /// Search with debounce
  Timer? _debounce;
  void setSearchQuery(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      _searchQuery = query;
      notifyListeners();
    });
  }

  /// Filter
  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  /// Internal: apply search + filter
  List<Task> _applyFilters() {
    Iterable<Task> result = _tasks;

    // Search
    if (_searchQuery.isNotEmpty) {
      result = result.where(
        (t) => t.title.toLowerCase().contains(_searchQuery.toLowerCase()),
      );
    }

    // Filter
    switch (_filter) {
      case TaskFilter.active:
        result = result.where((t) => !t.done);
        break;
      case TaskFilter.done:
        result = result.where((t) => t.done);
        break;
      case TaskFilter.all:
        break;
    }

    // Sort by createdAt (latest first)
    return result.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
