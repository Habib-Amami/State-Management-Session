import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/task.dart';
import '../../providers/task_provider.dart';
import 'edit_task_sheet.dart';
import 'priority_badge.dart';
import 'task_menu.dart';

class TaskListItem extends StatefulWidget {
  final Task task;

  const TaskListItem({super.key, required this.task});

  @override
  State<TaskListItem> createState() {
    return _TaskListItemState();
  }
}

class _TaskListItemState extends State<TaskListItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    log('TaskListItem build(): ${widget.task.title}');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          ListTile(
            leading: Checkbox(
              value: widget.task.isCompleted,
              onChanged: (_) {
                _toggleCompletion(context);
              },
            ),
            title: Text(
              widget.task.title,
              style: TextStyle(
                decoration: widget.task.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
                color: widget.task.isCompleted ? Colors.grey : null,
              ),
            ),
            subtitle: Row(
              spacing: 8,
              children: [
                PriorityBadge(priority: widget.task.priority),
                Text(
                  widget.task.category,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                  onPressed: () {
                    setState(() {
                      _expanded = !_expanded;
                    });
                  },
                ),
                TaskMenu(
                  onEdit: () {
                    _showEditSheet(context);
                  },
                  onDelete: () {
                    _confirmDelete(context);
                  },
                ),
              ],
            ),
          ),
          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.task.description,
                  style: const TextStyle(color: Colors.grey),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _toggleCompletion(BuildContext context) {
    // TODO: Call provider to toggle task completion
    // context.read<TaskProvider>().toggleTaskCompletion(widget.task.id);
  }

  void _showEditSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return EditTaskSheet(task: widget.task);
      },
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Delete Task?'),
          content: Text('Delete "${widget.task.title}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // TODO: Call provider to delete task
                // context.read<TaskProvider>().deleteTask(widget.task.id);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
