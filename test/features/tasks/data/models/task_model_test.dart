import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workspace_app/features/tasks/data/models/task_model.dart';
import 'package:flutter_workspace_app/features/tasks/domain/entities/task_entity.dart';

void main() {
  group('TaskModel', () {
    final now = DateTime(2023, 7, 20, 10, 0, 0);
    final json = {
      'id': 'test-id',
      'title': 'Test Task',
      'description': 'A description',
      'priority': 2,
      'status': 0,
      'due_date': '2023-08-01T00:00:00.000',
      'created_at': now.toIso8601String(),
      'updated_at': now.toIso8601String(),
      'tags': ['work', 'urgent'],
      'is_archived': false,
    };

    test('fromJson creates correct model', () {
      final model = TaskModel.fromJson(json);
      expect(model.id, 'test-id');
      expect(model.title, 'Test Task');
      expect(model.priority, TaskPriority.high);
      expect(model.tags, ['work', 'urgent']);
    });

    test('toJson produces correct map', () {
      final model = TaskModel.fromJson(json);
      final result = model.toJson();
      expect(result['id'], 'test-id');
      expect(result['priority'], 2);
      expect(result['tags'], ['work', 'urgent']);
    });

    test('fromEntity preserves all fields', () {
      final entity = TaskEntity(
        id: 'e1', title: 'Entity Task', createdAt: now, updatedAt: now,
        priority: TaskPriority.urgent, tags: ['test'],
      );
      final model = TaskModel.fromEntity(entity);
      expect(model.id, entity.id);
      expect(model.priority, TaskPriority.urgent);
    });
  });
}
