import 'dart:developer';

import 'package:flutter/material.dart';
import 'stat_chip.dart';

class StatsBar extends StatelessWidget {
  // issue: rebuilds every time any task changes, not just when counts change
  final int total;
  final int completed;
  final int pending;

  const StatsBar({
    super.key,
    required this.total,
    required this.completed,
    required this.pending,
  });

  @override
  Widget build(BuildContext context) {
    log('StatsBar build()');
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
