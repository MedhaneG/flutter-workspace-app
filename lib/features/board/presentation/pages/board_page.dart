import 'package:flutter/material.dart';
import '../widgets/board_column.dart';

class BoardPage extends StatelessWidget {
  const BoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Board')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            BoardColumn(title: 'To Do', color: Colors.blue),
            SizedBox(width: 16),
            BoardColumn(title: 'In Progress', color: Colors.orange),
            SizedBox(width: 16),
            BoardColumn(title: 'Done', color: Colors.green),
          ],
        ),
      ),
    );
  }
}
