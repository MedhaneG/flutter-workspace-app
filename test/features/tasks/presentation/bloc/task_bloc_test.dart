import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_workspace_app/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:flutter_workspace_app/features/tasks/presentation/bloc/task_event.dart';
import 'package:flutter_workspace_app/features/tasks/presentation/bloc/task_state.dart';
import 'package:flutter_workspace_app/features/tasks/domain/repositories/task_repository.dart';
import 'package:flutter_workspace_app/features/tasks/domain/entities/task_entity.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late TaskBloc bloc;
  late MockTaskRepository mockRepo;

  setUp(() {
    mockRepo = MockTaskRepository();
    bloc = TaskBloc(repository: mockRepo);
  });

  tearDown(() => bloc.close());

  group('LoadTasks', () {
    final tasks = [
      TaskEntity(id: '1', title: 'Test Task', createdAt: DateTime.now(), updatedAt: DateTime.now()),
    ];

    blocTest<TaskBloc, TaskState>(
      'emits [TaskLoading, TaskLoaded] when LoadTasks succeeds',
      build: () {
        when(mockRepo.getAllTasks()).thenAnswer((_) async => Right(tasks));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadTasks()),
      expect: () => [isA<TaskLoading>(), isA<TaskLoaded>()],
    );

    blocTest<TaskBloc, TaskState>(
      'emits [TaskLoading, TaskError] when LoadTasks fails',
      build: () {
        when(mockRepo.getAllTasks()).thenAnswer((_) async => const Left(DatabaseFailure('error')));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadTasks()),
      expect: () => [isA<TaskLoading>(), isA<TaskError>()],
    );
  });
}

