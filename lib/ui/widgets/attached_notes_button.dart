import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../common/task_notes_sheet.dart';

class AttachedNotesButton extends ConsumerWidget {
  final String taskId;
  final String taskTitle;

  const AttachedNotesButton({
    super.key,
    required this.taskId,
    required this.taskTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        visualDensity: VisualDensity.compact,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        side: BorderSide(
          color: isDark ? Colors.white24 : Colors.grey.shade300,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      icon: Icon(
        Icons.attach_file_rounded,
        size: 15,
        color: isDark ? Colors.indigoAccent.shade100 : Colors.indigo,
      ),
      label: Text(
        'Notes',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white70 : Colors.grey.shade800,
        ),
      ),
      onPressed: () => showTaskNotesSheet(
        context,
        ref,
        taskId: taskId,
        taskTitle: taskTitle,
      ),
    );
  }
}