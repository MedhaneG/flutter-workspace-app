import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workspace_app/features/notes/presentation/bloc/note_cubit.dart';

void main() {
  late NoteCubit cubit;
  setUp(() => cubit = NoteCubit());
  tearDown(() => cubit.close());

  test('initial state is empty list', () {
    expect(cubit.state, isEmpty);
  });

  test('createNote adds a note', () {
    cubit.createNote('Title', 'Content');
    expect(cubit.state.length, 1);
    expect(cubit.state.first.title, 'Title');
  });

  test('deleteNote removes note', () {
    cubit.createNote('Test', 'Content');
    final id = cubit.state.first.id;
    cubit.deleteNote(id);
    expect(cubit.state, isEmpty);
  });

  test('togglePin toggles pinned state', () {
    cubit.createNote('Pin Test', 'Content');
    final id = cubit.state.first.id;
    expect(cubit.state.first.isPinned, false);
    cubit.togglePin(id);
    expect(cubit.state.first.isPinned, true);
  });
}
