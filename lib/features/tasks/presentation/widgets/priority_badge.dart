import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/task_entity.dart';

class PriorityBadge extends StatelessWidget {
  final TaskPriority priority;
  const PriorityBadge({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.priorityColor(priority.index).withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(priority.name, style: TextStyle(fontSize: 11, color: AppColors.priorityColor(priority.index), fontWeight: FontWeight.w600)),
    );
  }
}
