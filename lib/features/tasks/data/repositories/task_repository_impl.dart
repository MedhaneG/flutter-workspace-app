import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  TaskRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<TaskEntity>>> getAllTasks() async {
    try {
      final tasks = await localDataSource.getAllTasks();
      return Right(tasks);
    } catch (e) {
      return Left(DatabaseFailure('Failed to load tasks: \$e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> getTaskById(String id) async {
    try {
      final task = await localDataSource.getTaskById(id);
      if (task == null) return const Left(DatabaseFailure('Task not found'));
      return Right(task);
    } catch (e) {
      return Left(DatabaseFailure('Failed to get task: \$e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> createTask(TaskEntity task) async {
    try {
      final model = TaskModel.fromEntity(task);
      await localDataSource.saveTask(model);
      return Right(task);
    } catch (e) {
      return Left(DatabaseFailure('Failed to create task: \$e'));
    }
  }

  @override
  Future<Either<Failure, TaskEntity>> updateTask(TaskEntity task) async {
    try {
      final model = TaskModel.fromEntity(task);
      await localDataSource.saveTask(model);
      return Right(task);
    } catch (e) {
      return Left(DatabaseFailure('Failed to update task: \$e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTask(String id) async {
    try {
      await localDataSource.deleteTask(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure('Failed to delete task: \$e'));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> getTasksByStatus(TaskStatus status) async {
    try {
      final tasks = await localDataSource.getAllTasks();
      return Right(tasks.where((t) => t.status == status).toList());
    } catch (e) {
      return Left(DatabaseFailure('Failed to filter tasks: \$e'));
    }
  }

  @override
  Future<Either<Failure, List<TaskEntity>>> searchTasks(String query) async {
    try {
      final tasks = await localDataSource.getAllTasks();
      final filtered = tasks.where((t) =>
        t.title.toLowerCase().contains(query.toLowerCase()) ||
        (t.description?.toLowerCase().contains(query.toLowerCase()) ?? false)
      ).toList();
      return Right(filtered);
    } catch (e) {
      return Left(DatabaseFailure('Search failed: \$e'));
    }
  }
}

