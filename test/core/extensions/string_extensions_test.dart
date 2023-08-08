import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_workspace_app/core/extensions/string_extensions.dart';

void main() {
  test('capitalize', () {
    expect('hello'.capitalize, 'Hello');
    expect(''.capitalize, '');
  });

  test('initials', () {
    expect('John Doe'.initials, 'JD');
    expect('Alice'.initials, 'A');
  });

  test('truncate', () {
    expect('Hello World'.truncate(5), 'Hello...');
    expect('Hi'.truncate(10), 'Hi');
  });
}
