import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/injection/injection.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import '../widgets/task_list_view.dart';
import '../widgets/create_task_dialog.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TaskBloc>()..add(LoadTasks()),
      child: const _TasksPageContent(),
    );
  }
}

class _TasksPageContent extends StatelessWidget {
  const _TasksPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context),
          ),
        ],
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TaskError) {
            return Center(child: Text('Error: \${state.message}'));
          }
          if (state is TaskLoaded) {
            if (state.filteredTasks.isEmpty) {
              return const Center(child: Text('No tasks yet. Tap + to add one!'));
            }
            return TaskListView(tasks: state.filteredTasks);
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    showDialog(context: context, builder: (_) => CreateTaskDialog(bloc: context.read<TaskBloc>()));
  }

  void _showSearch(BuildContext context) {
    // TODO: implement search UI
  }
}


// Pull to refresh
