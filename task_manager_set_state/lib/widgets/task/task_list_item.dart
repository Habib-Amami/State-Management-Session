import 'dart:developer';

import 'package:flutter/material.dart';
import '../../models/task.dart';
import 'priority_badge.dart';
import 'task_menu.dart';
import 'task_expanded_content.dart';

class TaskListItem extends StatefulWidget {
  // issue: needs 6 parameters just to function, tightly coupled to parent
  final Task task;
  final List<String> categories;
  final Function(String) onToggle;
  final Function(Task) onEdit;
  final Function(String) onDelete;
  final Function(Task) onUpdate;

  const TaskListItem({
    super.key,
    required this.task,
    required this.categories,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
    required this.onUpdate,
  });

  @override
  State<TaskListItem> createState() => _TaskListItemState();
}

class _TaskListItemState extends State<TaskListItem> {
  // issue: local expanded state is fine, but widget rebuilds from parent too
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
              onChanged: (_) => widget.onToggle(widget.task.id),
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
                  onPressed: () => setState(() => _expanded = !_expanded),
                ),
                TaskMenu(
                  onEdit: () => widget.onEdit(widget.task),
                  onDelete: () => _confirmDelete(context),
                ),
              ],
            ),
          ),
          if (_expanded)
            TaskExpandedContent(
              task: widget.task,
              categories: widget.categories,
            ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Task?'),
        content: Text('Delete "${widget.task.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onDelete(widget.task.id);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
