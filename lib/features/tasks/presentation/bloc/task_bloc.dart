import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;
  final _uuid = const Uuid();

  TaskBloc({required this.repository}) : super(TaskInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<CreateTask>(_onCreateTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
    on<ChangeTaskStatus>(_onChangeStatus);
    on<SearchTasks>(_onSearch);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    final result = await repository.getAllTasks();
    result.fold(
      (failure) => emit(TaskError(failure.message)),
      (tasks) => emit(TaskLoaded(tasks: tasks)),
    );
  }

  Future<void> _onCreateTask(CreateTask event, Emitter<TaskState> emit) async {
    final now = DateTime.now();
    final task = TaskEntity(
      id: _uuid.v4(),
      title: event.title,
      description: event.description,
      priority: event.priority,
      dueDate: event.dueDate,
      createdAt: now,
      updatedAt: now,
    );
    await repository.createTask(task);
    add(LoadTasks());
  }

  Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
    await repository.updateTask(event.task);
    add(LoadTasks());
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    await repository.deleteTask(event.taskId);
    add(LoadTasks());
  }

  Future<void> _onChangeStatus(ChangeTaskStatus event, Emitter<TaskState> emit) async {
    final result = await repository.getTaskById(event.taskId);
    result.fold((_) => null, (task) async {
      final updated = task.copyWith(status: event.newStatus);
      await repository.updateTask(updated);
      add(LoadTasks());
    });
  }

  Future<void> _onSearch(SearchTasks event, Emitter<TaskState> emit) async {
    if (state is TaskLoaded) {
      final current = state as TaskLoaded;
      if (event.query.isEmpty) {
        emit(TaskLoaded(tasks: current.tasks));
      } else {
        final filtered = current.tasks.where((t) =>
          t.title.toLowerCase().contains(event.query.toLowerCase())
        ).toList();
        emit(TaskLoaded(tasks: current.tasks, filteredTasks: filtered));
      }
    }
  }
}

