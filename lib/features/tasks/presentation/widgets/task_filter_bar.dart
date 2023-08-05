import 'package:flutter/material.dart';
import '../../domain/entities/task_entity.dart';

class TaskFilterBar extends StatelessWidget {
  final TaskStatus? selected;
  final ValueChanged<TaskStatus?> onChanged;
  const TaskFilterBar({super.key, this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(children: [
        _chip(context, 'All', null),
        _chip(context, 'To Do', TaskStatus.todo),
        _chip(context, 'In Progress', TaskStatus.inProgress),
        _chip(context, 'Done', TaskStatus.done),
      ]),
    );
  }

  Widget _chip(BuildContext ctx, String label, TaskStatus? status) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(label: Text(label), selected: selected == status, onSelected: (_) => onChanged(status)),
    );
  }
}
