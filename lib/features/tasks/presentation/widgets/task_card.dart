import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task_entity.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity task;
  const TaskCard({super.key, required this.task});

  Color get _priorityColor {
    switch (task.priority) {
      case TaskPriority.urgent: return Colors.red;
      case TaskPriority.high: return Colors.orange;
      case TaskPriority.medium: return Colors.blue;
      case TaskPriority.low: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Checkbox(
          value: task.status == TaskStatus.done,
          onChanged: (checked) {
            final newStatus = checked == true ? TaskStatus.done : TaskStatus.todo;
            context.read<TaskBloc>().add(ChangeTaskStatus(task.id, newStatus));
          },
        ),
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.status == TaskStatus.done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: task.description != null ? Text(task.description!, maxLines: 1, overflow: TextOverflow.ellipsis) : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: _priorityColor, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            if (task.dueDate != null) Text(_formatDate(task.dueDate!), style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '\${date.month}/\${date.day}';
  }
}


// Haptic feedback
