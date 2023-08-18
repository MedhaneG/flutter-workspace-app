import 'package:flutter/material.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calendar')),
      body: Column(
        children: [
          // Simplified calendar header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(icon: const Icon(Icons.chevron_left), onPressed: _previousMonth),
                Text(
                  '\${_monthName(_focusedDay.month)} \${_focusedDay.year}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                IconButton(icon: const Icon(Icons.chevron_right), onPressed: _nextMonth),
              ],
            ),
          ),
          // Tasks for selected day
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Tasks for \${_selectedDay.month}/\${_selectedDay.day}', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 12),
                const Card(child: ListTile(title: Text('Review PR'), subtitle: Text('Due today'))),
                const Card(child: ListTile(title: Text('Team standup'), subtitle: Text('10:00 AM'))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _previousMonth() => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1));
  void _nextMonth() => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1));

  String _monthName(int month) => ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][month - 1];
}

