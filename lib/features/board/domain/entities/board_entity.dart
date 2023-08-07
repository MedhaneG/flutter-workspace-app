import 'package:equatable/equatable.dart';

class BoardColumn extends Equatable {
  final String id;
  final String title;
  final List<String> taskIds;
  final int order;

  const BoardColumn({required this.id, required this.title, this.taskIds = const [], this.order = 0});

  @override
  List<Object?> get props => [id, title, taskIds, order];
}
