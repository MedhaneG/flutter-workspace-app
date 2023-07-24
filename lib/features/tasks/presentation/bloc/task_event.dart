import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTasks extends TaskEvent {}

class CreateTask extends TaskEvent {
  final String title;
  final String? description;
  final TaskPriority priority;
  final DateTime? dueDate;

  CreateTask({required this.title, this.description, this.priority = TaskPriority.medium, this.dueDate});

  @override
  List<Object?> get props => [title, description, priority, dueDate];
}

class UpdateTask extends TaskEvent {
  final TaskEntity task;
  UpdateTask(this.task);
  @override
  List<Object?> get props => [task];
}

class DeleteTask extends TaskEvent {
  final String taskId;
  DeleteTask(this.taskId);
  @override
  List<Object?> get props => [taskId];
}

class ChangeTaskStatus extends TaskEvent {
  final String taskId;
  final TaskStatus newStatus;
  ChangeTaskStatus(this.taskId, this.newStatus);
  @override
  List<Object?> get props => [taskId, newStatus];
}

class SearchTasks extends TaskEvent {
  final String query;
  SearchTasks(this.query);
  @override
  List<Object?> get props => [query];
}
