import 'package:flutter/material.dart';
import '../../models/task.dart';

class TaskExpandedContent extends StatelessWidget {
  final Task task;
  final List<String> categories;

  const TaskExpandedContent({
    super.key,
    required this.task,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(task.description, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
