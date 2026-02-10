import 'dart:developer';

import 'package:flutter/material.dart';
import '../../models/task.dart';
import 'task_list_item.dart';

class TaskList extends StatelessWidget {
  // issue: receives callbacks that must be passed down to each item
  final List<Task> tasks;
  final List<String> categories;
  final Function(String) onToggle;
  final Function(Task) onEdit;
  final Function(String) onDelete;
  final Function(Task) onUpdate;

  const TaskList({
    super.key,
    required this.tasks,
    required this.categories,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    log('TaskList build()');

    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks yet. Add one!'));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        // issue: no key means flutter may not optimize item reuse correctly
        // issue: all items rebuild when parent rebuilds even if unchanged
        return TaskListItem(
          task: tasks[index],
          categories: categories,
          onToggle: onToggle,
          onEdit: onEdit,
          onDelete: onDelete,
          onUpdate: onUpdate,
        );
      },
    );
  }
}
