import 'dart:convert';
import 'package:pocket_task_project/data/models/task_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TaskRepository {
  static const _storageKey = "pocket_tasks_v1";

  /// Loads all tasks from shared_preferences
  Future<List<Task>> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((e) => Task.fromJson(e)).toList();
  }

  /// Saves tasks to shared_preferences
  Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(tasks.map((e) => e.toJson()).toList());
    await prefs.setString(_storageKey, jsonString);
  }

  /// Add a new task
  Future<List<Task>> addTask(Task newTask) async {
    final tasks = await loadTasks();
    tasks.add(newTask);
    await saveTasks(tasks);
    return tasks;
  }

  /// Toggle done status
  Future<List<Task>> toggleTask(String id) async {
    final tasks = await loadTasks();
    final index = tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      final task = tasks[index];
      tasks[index] = Task(
        id: task.id,
        title: task.title,
        done: !task.done,
        createdAt: task.createdAt,
      );
      await saveTasks(tasks);
    }
    return tasks;
  }

  /// Delete a task
  Future<List<Task>> deleteTask(String id) async {
    final tasks = await loadTasks();
    tasks.removeWhere((t) => t.id == id);
    await saveTasks(tasks);
    return tasks;
  }

  /// Clear all tasks (optional, helpful for debugging)
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}
