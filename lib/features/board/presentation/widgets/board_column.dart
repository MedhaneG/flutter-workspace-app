import 'package:flutter/material.dart';

class BoardColumn extends StatelessWidget {
  final String title;
  final Color color;
  const BoardColumn({super.key, required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                Text('3', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          ...List.generate(3, (i) => Padding(
            padding: const EdgeInsets.all(8),
            child: Card(child: ListTile(title: Text('Task \${i + 1}'), subtitle: const Text('Description'))),
          )),
        ],
      ),
    );
  }
}

