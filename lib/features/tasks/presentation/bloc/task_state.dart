import 'package:equatable/equatable.dart';
import '../../domain/entities/task_entity.dart';

abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<TaskEntity> tasks;
  final List<TaskEntity> filteredTasks;
  final TaskStatus? filterStatus;

  TaskLoaded({required this.tasks, List<TaskEntity>? filteredTasks, this.filterStatus})
    : filteredTasks = filteredTasks ?? tasks;

  int get todoCount => tasks.where((t) => t.status == TaskStatus.todo).length;
  int get inProgressCount => tasks.where((t) => t.status == TaskStatus.inProgress).length;
  int get doneCount => tasks.where((t) => t.status == TaskStatus.done).length;

  @override
  List<Object?> get props => [tasks, filteredTasks, filterStatus];
}

class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
  @override
  List<Object?> get props => [message];
}
