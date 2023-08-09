import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;
  GetTasks(this.repository);

  Future<Either<Failure, List<TaskEntity>>> call({TaskStatus? filterStatus}) async {
    if (filterStatus != null) {
      return repository.getTasksByStatus(filterStatus);
    }
    return repository.getAllTasks();
  }
}
