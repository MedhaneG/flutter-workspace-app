import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workspace_app/core/extensions/date_extensions.dart';

void main() {
  test('formatted', () {
    final date = DateTime(2023, 7, 20);
    expect(date.formatted, '7/20/2023');
  });

  test('isToday', () {
    expect(DateTime.now().isToday, true);
    expect(DateTime(2020, 1, 1).isToday, false);
  });

  test('isOverdue', () {
    expect(DateTime(2020, 1, 1).isOverdue, true);
    expect(DateTime.now().add(const Duration(days: 1)).isOverdue, false);
  });
}
