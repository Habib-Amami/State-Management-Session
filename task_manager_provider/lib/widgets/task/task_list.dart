import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/task.dart';
import '../../providers/task_provider.dart';
import 'task_list_item.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context) {
    log('TaskList build()');

    // TODO: Use Consumer<TaskProvider> to listen to changes
    // Consumer rebuilds this widget when provider calls notifyListeners()
    //
    // return Consumer<TaskProvider>(
    //   builder: (context, provider, child) {
    //     final tasks = provider.tasks;
    //
    //     if (tasks.isEmpty) {
    //       return const Center(child: Text('No tasks yet. Add one!'));
    //     }
    //
    //     return ListView.builder(
    //       itemCount: tasks.length,
    //       itemBuilder: (context, index) {
    //         return TaskListItem(task: tasks[index]);
    //       },
    //     );
    //   },
    // );

    final List<Task> tasks = [
      Task(
        id: 'dummy',
        title: 'Sample Task',
        description: 'This is a dummy task to preview the UI',
        priority: TaskPriority.medium,
        category: 'General',
      ),
    ];

    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks yet. Add one!'));
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return TaskListItem(task: tasks[index]);
      },
    );
  }
}
