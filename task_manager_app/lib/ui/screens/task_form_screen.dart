import 'package:flutter/material.dart';
import 'package:task_manager_app/config/constants.dart';
import 'package:task_manager_app/models/task.dart';
import 'package:task_manager_app/repositories/task_repository.dart';

class TaskFormScreen extends StatefulWidget {
  final TaskRepository taskRepository;

  const TaskFormScreen({
    Key? key,
    required this.taskRepository,
  }) : super(key: key);

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  DateTime? _dueDate;
  bool _isCompleted = false;
  bool _isSaving = false;
  String? _error;
  Task? _editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Task && _editing == null) {
      _editing = args;
      _titleCtrl.text = args.title;
      _descriptionCtrl.text = args.description ?? '';
      _dueDate = args.dueDate;
      _isCompleted = args.isCompleted;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final initial = _dueDate ?? now;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
      });
    }
  }

  String? _validateTitle(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Title is required';
    if (v.length < AppConstants.titleMinLength) {
      return 'Title must be at least ${AppConstants.titleMinLength} characters';
    }
    if (v.length > AppConstants.titleMaxLength) {
      return 'Title must be at most ${AppConstants.titleMaxLength} characters';
    }
    return null;
  }

  String? _validateDescription(String? value) {
    final v = value?.trim() ?? '';
    if (v.length > AppConstants.descriptionMaxLength) {
      return 'Description must be at most ${AppConstants.descriptionMaxLength} characters';
    }
    return null;
  }

  Future<void> _save() async {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    try {
      final now = DateTime.now();
      if (_editing == null) {
        final id = 't_${DateTime.now().millisecondsSinceEpoch}';
        final task = Task.create(
          id: id,
          title: _titleCtrl.text.trim(),
          description: _descriptionCtrl.text.trim().isEmpty ? null : _descriptionCtrl.text.trim(),
          dueDate: _dueDate,
        ).copyWith(isCompleted: _isCompleted);
        await widget.taskRepository.create(task);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task created')),
        );
      } else {
        final updated = _editing!.copyWith(
          title: _titleCtrl.text.trim(),
          description: _descriptionCtrl.text.trim().isEmpty ? null : _descriptionCtrl.text.trim(),
          dueDate: _dueDate,
          isCompleted: _isCompleted,
          updatedAt: now,
        );
        await widget.taskRepository.update(updated);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Task updated')),
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEditing = _editing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Task' : 'Add Task'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (_error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(_error!, style: TextStyle(color: scheme.error)),
                      ),
                    TextFormField(
                      controller: _titleCtrl,
                      decoration: const InputDecoration(labelText: 'Title'),
                      validator: _validateTitle,
                      enabled: !_isSaving,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descriptionCtrl,
                      decoration: const InputDecoration(labelText: 'Description'),
                      maxLines: 3,
                      validator: _validateDescription,
                      enabled: !_isSaving,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: InputDecorator(
                            decoration: const InputDecoration(labelText: 'Due date'),
                            child: Row(
                              children: [
                                Text(_dueDate == null
                                    ? 'Not set'
                                    : '${_dueDate!.year}-${_dueDate!.month.toString().padLeft(2, '0')}-${_dueDate!.day.toString().padLeft(2, '0')}'),
                                const Spacer(),
                                TextButton.icon(
                                  onPressed: _isSaving ? null : _pickDueDate,
                                  icon: const Icon(Icons.date_range),
                                  label: const Text('Pick'),
                                ),
                                if (_dueDate != null)
                                  TextButton(
                                    onPressed: _isSaving
                                        ? null
                                        : () => setState(() {
                                              _dueDate = null;
                                            }),
                                    child: const Text('Clear'),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      value: _isCompleted,
                      onChanged: _isSaving ? null : (v) => setState(() => _isCompleted = v),
                      title: const Text('Completed'),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close),
                            label: const Text('Cancel'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _isSaving ? null : _save,
                            icon: _isSaving
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  )
                                : const Icon(Icons.save),
                            label: Text(_isSaving ? 'Saving...' : (isEditing ? 'Update' : 'Create')),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
