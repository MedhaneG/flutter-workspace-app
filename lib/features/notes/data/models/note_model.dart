import '../../domain/entities/note_entity.dart';

class NoteModel extends NoteEntity {
  const NoteModel({required super.id, required super.title, required super.content, required super.createdAt, required super.updatedAt, super.isPinned, super.color});

  factory NoteModel.fromJson(Map<String, dynamic> json) => NoteModel(
    id: json['id'], title: json['title'], content: json['content'],
    createdAt: DateTime.parse(json['created_at']), updatedAt: DateTime.parse(json['updated_at']),
    isPinned: json['is_pinned'] ?? false, color: json['color'],
  );

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'content': content, 'created_at': createdAt.toIso8601String(), 'updated_at': updatedAt.toIso8601String(), 'is_pinned': isPinned, 'color': color};
}
