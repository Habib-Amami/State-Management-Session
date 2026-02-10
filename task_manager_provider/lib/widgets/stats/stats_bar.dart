import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import 'stat_chip.dart';

class StatsBar extends StatelessWidget {
  const StatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    log('StatsBar build()');

    // TODO: Use context.select to get values from TaskProvider
    // context.select<TaskProvider, int>((p) { return p.totalCount; })
    // This only rebuilds when the selected value changes
    final total = 0;
    final completed = 0;
    final pending = 0;

    return Container(
      padding: const EdgeInsets.all(16),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          StatChip(label: 'Total', count: total, color: Colors.blue),
          StatChip(label: 'Done', count: completed, color: Colors.green),
          StatChip(label: 'Pending', count: pending, color: Colors.orange),
        ],
      ),
    );
  }
}
