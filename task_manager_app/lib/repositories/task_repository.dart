import 'package:task_manager_app/models/task.dart';
import 'package:task_manager_app/services/task_service.dart';

class TaskRepository {
  final TaskService _service;

  TaskRepository(this._service);

  Stream<List<Task>> get tasksStream => _service.tasksStream;

  Future<List<Task>> fetchAll() => _service.fetchAll();

  Future<Task> create(Task task) => _service.create(task);

  Future<Task> update(Task task) => _service.update(task.id, task);

  Future<void> delete(String id) => _service.delete(id);

  Future<void> toggleComplete(String id) => _service.toggleComplete(id);
}
