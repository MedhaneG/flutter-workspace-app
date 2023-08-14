import 'package:equatable/equatable.dart';

class CalendarEvent extends Equatable {
  final String id;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final String? description;
  final String color;

  const CalendarEvent({required this.id, required this.title, required this.startTime, required this.endTime, this.description, this.color = '#6366F1'});

  @override
  List<Object?> get props => [id, title, startTime, endTime];
}
