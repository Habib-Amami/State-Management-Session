import 'dart:developer';

import 'package:flutter/material.dart';
import '../widgets/stats/stats_bar.dart';
import '../widgets/task/task_list.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log('HomeScreen build()');

    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager (Provider)')),
      body: const Column(
        children: [
          StatsBar(),
          Expanded(child: TaskList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) {
                return const AddTaskScreen();
              },
            ),
          );
        },
        label: const Text('Add Task'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
