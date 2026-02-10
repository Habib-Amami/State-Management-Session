import 'dart:developer';

import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/stats/stats_bar.dart';
import '../widgets/task/task_list.dart';
import 'add_task_screen.dart';
import '../widgets/task/edit_task_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // issue: state is local to this widget, cannot be accessed by other screens
  // issue: if app grows, all state logic stays here making this file huge
  List<Task> _tasks = [];
  final List<String> _categories = ['General', 'Work', 'Personal', 'Shopping'];

  @override
  void initState() {
    super.initState();
    _tasks = [
      Task(
        id: '1',
        title: 'Complete Flutter project',
        description: 'Finish the task manager app',
        priority: TaskPriority.high,
        category: 'Work',
      ),
      Task(
        id: '2',
        title: 'Buy groceries',
        description: 'Milk, eggs, bread',
        priority: TaskPriority.medium,
        category: 'Shopping',
      ),
      Task(
        id: '3',
        title: 'Exercise',
        description: '30 minutes cardio',
        priority: TaskPriority.low,
        category: 'Personal',
      ),
      Task(
        id: '4',
        title: 'Read documentation',
        priority: TaskPriority.medium,
        category: 'Work',
        description: 'Study Flutter widgets',
      ),
    ];
  }

  void _addTask(Task task) {
    // issue: setstate rebuilds entire homescreen and all children
    setState(() {
      _tasks.add(task);
      log('Added 1 task ');
    });
  }

  void _updateTask(Task updatedTask) {
    setState(() {
      final int index = _tasks.indexWhere((t) => t.id == updatedTask.id);
      if (index != -1) _tasks[index] = updatedTask;
      log('Updated 1 task');
    });
  }

  void _deleteTask(String taskId) {
    setState(() {
      _tasks.removeWhere((t) => t.id == taskId);
      log('Deleted 1 task');
    });
  }

  void _toggleTaskCompletion(String taskId) {
    // issue: toggling one checkbox rebuilds statsbar and all task items
    setState(() {
      final int index = _tasks.indexWhere((t) => t.id == taskId);
      if (index != -1) _tasks[index].isCompleted = !_tasks[index].isCompleted;
      log('Toggled 1 checkbox');
    });
  }

  int get _completedCount => _tasks.where((t) => t.isCompleted).length;
  int get _pendingCount => _tasks.where((t) => !t.isCompleted).length;

  @override
  Widget build(BuildContext context) {
    log('HomeScreen build()');

    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: Column(
        children: [
          // issue: statsbar rebuilds even when only a task title changes
          StatsBar(
            total: _tasks.length,
            completed: _completedCount,
            pending: _pendingCount,
          ),
          Expanded(
            // issue: passing callbacks down multiple levels (prop drilling)
            child: TaskList(
              tasks: _tasks,
              categories: _categories,
              onToggle: _toggleTaskCompletion,
              onEdit: (task) => _showEditSheet(context, task),
              onDelete: _deleteTask,
              onUpdate: _updateTask,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  AddTaskScreen(categories: _categories, onSave: _addTask),
            ),
          );
        },
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  void _showEditSheet(BuildContext context, Task task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => EditTaskSheet(
        task: task,
        categories: _categories,
        onSave: (updated) {
          _updateTask(updated);
          Navigator.pop(context);
        },
      ),
    );
  }
}
