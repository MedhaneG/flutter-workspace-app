import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/board_entity.dart';

class BoardState {
  final List<BoardColumn> columns;
  const BoardState({this.columns = const []});
}

class BoardCubit extends Cubit<BoardState> {
  BoardCubit() : super(BoardState(columns: [
    const BoardColumn(id: '1', title: 'To Do', taskIds: ['t1', 't2'], order: 0),
    const BoardColumn(id: '2', title: 'In Progress', taskIds: ['t3'], order: 1),
    const BoardColumn(id: '3', title: 'Done', taskIds: ['t4', 't5'], order: 2),
  ]));

  void moveTask(String taskId, String fromCol, String toCol) {
    final cols = state.columns.map((c) {
      if (c.id == fromCol) return BoardColumn(id: c.id, title: c.title, taskIds: c.taskIds.where((id) => id != taskId).toList(), order: c.order);
      if (c.id == toCol) return BoardColumn(id: c.id, title: c.title, taskIds: [...c.taskIds, taskId], order: c.order);
      return c;
    }).toList();
    emit(BoardState(columns: cols));
  }

  void addColumn(String title) {
    emit(BoardState(columns: [...state.columns, BoardColumn(id: DateTime.now().millisecondsSinceEpoch.toString(), title: title, order: state.columns.length)]));
  }
}

