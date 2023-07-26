import 'package:equatable/equatable.dart';

class NoteEntity extends Equatable {
  final String id;
  final String title;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPinned;
  final String? color;

  const NoteEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
    this.isPinned = false,
    this.color,
  });

  NoteEntity copyWith({String? title, String? content, bool? isPinned, String? color}) {
    return NoteEntity(
      id: id, title: title ?? this.title, content: content ?? this.content,
      createdAt: createdAt, updatedAt: DateTime.now(),
      isPinned: isPinned ?? this.isPinned, color: color ?? this.color,
    );
  }

  @override
  List<Object?> get props => [id, title, content, isPinned];
}
