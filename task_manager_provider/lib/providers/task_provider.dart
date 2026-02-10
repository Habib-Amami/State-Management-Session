import 'dart:developer';

import 'package:flutter/foundation.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [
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
      isCompleted: true,
    ),
    Task(
      id: '4',
      title: 'Read documentation',
      description: 'Review Flutter and Provider docs',
      priority: TaskPriority.medium,
      category: 'Work',
    ),
  ];

  // TODO: Implement getter for tasks list

  // TODO: Implement getter for totalCount (total number of tasks)

  // TODO: Implement getter for completedCount (tasks where isCompleted is true)

  // TODO: Implement getter for pendingCount (tasks where isCompleted is false)

  // TODO: Implement addTask(Task task)
  // - Add task to _tasks list
  // - Call notifyListeners()

  // TODO: Implement updateTask(Task updatedTask)
  // - Find task by id using indexWhere
  // - Replace task at that index
  // - Call notifyListeners()

  // TODO: Implement deleteTask(String taskId)
  // - Remove task from list using removeWhere
  // - Call notifyListeners()

  // TODO: Implement toggleTaskCompletion(String taskId)
  // - Find task by id
  // - Toggle its isCompleted property
  // - Call notifyListeners()
}
