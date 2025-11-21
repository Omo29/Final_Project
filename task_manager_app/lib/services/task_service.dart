import 'dart:async';
import 'package:task_manager_app/models/task.dart';

class TaskService {
  final List<Task> _tasks = <Task>[];
  final StreamController<List<Task>> _taskStreamController =
      StreamController<List<Task>>.broadcast();

  Stream<List<Task>> get tasksStream => _taskStreamController.stream;

  List<Task> get tasks => List.unmodifiable(_tasks);

  void seedSampleData() {
    if (_tasks.isNotEmpty) return;
    final now = DateTime.now();
    _tasks.addAll([
      Task.create(
        id: 't1',
        title: 'Plan weekly sprint',
        description: 'Review backlog, assign tasks, define objectives',
        dueDate: now.add(const Duration(days: 2)),
      ),
      Task.create(
        id: 't2',
        title: 'Client call: Project Alpha',
        description: 'Discuss milestones and blockers',
        dueDate: now.add(const Duration(days: 1)),
      ),
      Task.create(
        id: 't3',
        title: 'Write unit tests',
        description: 'Cover services and repositories',
        dueDate: now.add(const Duration(days: 5)),
      ),
    ]);
    _emit();
  }

  Future<List<Task>> fetchAll() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_tasks);
  }

  Future<Task> create(Task task) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _tasks.insert(0, task);
    _emit();
    return task;
  }

  Future<Task> update(String id, Task updated) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw TaskException('Task not found.');
    }
    _tasks[index] = updated.copyWith(updatedAt: DateTime.now());
    _emit();
    return _tasks[index];
  }

  Future<void> delete(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw TaskException('Task not found.');
    }
    _tasks.removeAt(index);
    _emit();
  }

  Future<void> toggleComplete(String id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) {
      throw TaskException('Task not found.');
    }
    final task = _tasks[index];
    _tasks[index] = task.copyWith(
      isCompleted: !task.isCompleted,
      updatedAt: DateTime.now(),
    );
    _emit();
  }

  void _emit() {
    _taskStreamController.add(List.unmodifiable(_tasks));
  }

  void dispose() {
    _taskStreamController.close();
  }
}

class TaskException implements Exception {
  final String message;
  TaskException(this.message);
  @override
  String toString() => 'TaskException: $message';
}
