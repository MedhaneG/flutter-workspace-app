import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';
import 'task_card.dart';

class TaskListView extends StatelessWidget {
  final List<TaskEntity> tasks;
  const TaskListView({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) => TaskCard(task: tasks[index]),
    );
  }
}
