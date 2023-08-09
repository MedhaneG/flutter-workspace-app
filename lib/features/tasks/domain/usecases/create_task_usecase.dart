import 'package:dartz/dartz.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/error/failures.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class CreateTaskUseCase {
  final TaskRepository repository;
  const CreateTaskUseCase(this.repository);

  Future<Either<Failure, TaskEntity>> call({
    required String title,
    String? description,
    TaskPriority priority = TaskPriority.medium,
    DateTime? dueDate,
  }) {
    final now = DateTime.now();
    final task = TaskEntity(
      id: const Uuid().v4(), title: title, description: description,
      priority: priority, dueDate: dueDate, createdAt: now, updatedAt: now,
    );
    return repository.createTask(task);
  }
}
