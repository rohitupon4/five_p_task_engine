import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../state/task_repository.dart';

Future<void> showDeleteTaskConfirmation(
  BuildContext context,
  WidgetRef ref, {
  required String taskId,
  required String taskTitle,
  VoidCallback? onDeleted,
}) async {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Delete Task?'),
      content: Text(
        'Are you sure you want to permanently remove "$taskTitle"? All checklists, subtasks, and execution logs will be deleted.',
        style: TextStyle(color: isDark ? Colors.white70 : Colors.black87),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(
            'Cancel',
            style: TextStyle(color: isDark ? Colors.white60 : Colors.grey[700]),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  if (confirmed == true) {
    await ref.read(taskRepositoryProvider).deleteTask(taskId);
    if (context.mounted) {
      onDeleted?.call();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Deleted "$taskTitle"'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}