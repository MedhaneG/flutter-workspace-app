import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/note_entity.dart';

class NoteCubit extends Cubit<List<NoteEntity>> {
  final _uuid = const Uuid();
  NoteCubit() : super([]);

  void createNote(String title, String content) {
    final now = DateTime.now();
    emit([NoteEntity(id: _uuid.v4(), title: title, content: content, createdAt: now, updatedAt: now), ...state]);
  }

  void updateNote(String id, {String? title, String? content}) {
    emit(state.map((n) => n.id == id ? n.copyWith(title: title, content: content) : n).toList());
  }

  void deleteNote(String id) => emit(state.where((n) => n.id != id).toList());
  void togglePin(String id) => emit(state.map((n) => n.id == id ? n.copyWith(isPinned: !n.isPinned) : n).toList());
}

