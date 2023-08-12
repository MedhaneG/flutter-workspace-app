import 'package:flutter/material.dart';

Future<bool> showConfirmDialog(BuildContext context, {required String title, String? message, String confirmText = 'Delete', Color? confirmColor}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: message != null ? Text(message) : null,
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: FilledButton.styleFrom(backgroundColor: confirmColor ?? Colors.red),
          child: Text(confirmText),
        ),
      ],
    ),
  );
  return result ?? false;
}
