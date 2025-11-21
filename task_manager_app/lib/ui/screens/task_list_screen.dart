import 'package:flutter/material.dart';
import 'package:task_manager_app/models/task.dart';
import 'package:task_manager_app/repositories/task_repository.dart';
import 'package:task_manager_app/repositories/auth_repository.dart';
import 'package:task_manager_app/ui/widgets/task_item.dart';

class TaskListScreen extends StatefulWidget {
  final TaskRepository taskRepository;
  final AuthRepository authRepository;

  const TaskListScreen({
    Key? key,
    required this.taskRepository,
    required this.authRepository,
  }) : super(key: key);

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late Future<List<Task>> _initialLoad;
  List<Task> _tasks = [];
  String? _error;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initialLoad = _loadTasks();
    widget.taskRepository.tasksStream.listen((data) {
      if (!mounted) return;
      setState(() {
        _tasks = data;
      });
    });
  }

  Future<List<Task>> _loadTasks() async {
    try {
      final data = await widget.taskRepository.fetchAll();
      setState(() {
        _tasks = data;
      });
      return data;
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
      return [];
    }
  }

  Future<void> _deleteTask(String id) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      await widget.taskRepository.delete(id);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task deleted')),
      );
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleComplete(String id) async {
    try {
      await widget.taskRepository.toggleComplete(id);
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    }
  }

  Future<void> _logout() async {
    await widget.authRepository.logout();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed('/');
  }

  void _openForm([Task? task]) {
    Navigator.of(context).pushNamed('/task_form', arguments: task);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final currentUser = widget.authRepository.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          if (currentUser != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Chip(
                label: Text(
                  currentUser.email,
                  style: TextStyle(color: scheme.onSecondaryContainer),
                ),
                backgroundColor: scheme.secondaryContainer,
              ),
            ),
          IconButton(
            tooltip: 'Logout',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: FutureBuilder<List<Task>>(
        future: _initialLoad,
        builder: (context, snapshot) {
          final isInitialLoading = snapshot.connectionState == ConnectionState.waiting;
          final showLoading = isInitialLoading || _isLoading;

          return Stack(
            children: [
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _error!,
                    style: TextStyle(color: scheme.error),
                  ),
                ),
              if (_tasks.isEmpty && !showLoading)
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.inbox, size: 48, color: scheme.onSurfaceVariant),
                      const SizedBox(height: 8),
                      const Text('No tasks found. Tap + to add one.'),
                    ],
                  ),
                ),
              ListView.separated(
                padding: const EdgeInsets.only(bottom: 88, top: 8),
                itemCount: _tasks.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final task = _tasks[index];
                  return TaskItem(
                    task: task,
                    onEdit: () => _openForm(task),
                    onDelete: () => _deleteTask(task.id),
                    onToggleComplete: () => _toggleComplete(task.id),
                  );
                },
              ),
              if (showLoading)
                const Align(
                  alignment: Alignment.topCenter,
                  child: LinearProgressIndicator(),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        tooltip: 'Add Task',
        icon: const Icon(Icons.add),
        label: const Text('New Task'),
      ),
    );
  }
}
