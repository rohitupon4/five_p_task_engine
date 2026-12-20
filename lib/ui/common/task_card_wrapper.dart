import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';
import '../modals/new_task_bottom_sheet.dart';
import '../screens/task_detail_screen.dart';
import 'task_notes_sheet.dart';
import 'universal_move_modal.dart';

class TaskCardWrapper extends ConsumerWidget {
  final HydratedTask task;
  final Color badgeColor;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onAction;

  const TaskCardWrapper({
    super.key,
    required this.task,
    required this.badgeColor,
    required this.actionLabel,
    required this.actionIcon,
    required this.onAction,
  });

  String _formatTimestamp(DateTime dt) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final month = months[dt.month - 1];
    final day = dt.day.toString().padLeft(2, '0');
    final hourRaw = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final hour = hourRaw.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$month $day, $hour:$minute $period';
  }

  String _getImportanceShort(int score) {
    switch (score) {
      case 0: return 'Not Imp';
      case 1: return 'Imp';
      case 2: return 'V Imp';
      default: return 'Imp';
    }
  }

  Color _getImportanceColor(int score, bool isDark) {
    switch (score) {
      case 0: return isDark ? Colors.white38 : Colors.grey.shade600;
      case 1: return Colors.orangeAccent;
      case 2: return Colors.redAccent;
      default: return Colors.orangeAccent;
    }
  }

  String _getUrgencyShort(int score) {
    switch (score) {
      case 0: return 'Not Urgent';
      case 1: return 'Urgent';
      case 2: return 'V Urg';
      default: return 'Urgent';
    }
  }

  Color _getUrgencyColor(int score, bool isDark) {
    switch (score) {
      case 0: return isDark ? Colors.white38 : Colors.grey.shade600;
      case 1: return Colors.blueAccent;
      case 2: return Colors.purpleAccent;
      default: return Colors.blueAccent;
    }
  }

  void _handleTaskTap(BuildContext context) {
    final t = task.task;
    if (t.currentStage == StageEnum.finished ||
         t.priorityCategory == PriorityEnum.concentrate ||
         t.priorityCategory == PriorityEnum.automate ||
         t.priorityCategory == PriorityEnum.delegate) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailScreen(taskId: t.id)));
      return;
    }
    switch (t.priorityCategory) {
      case PriorityEnum.procrastinate:
      case PriorityEnum.eliminate:
        showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => UniversalMoveModal(task: task));
        break;
      default:
        Navigator.push(context, MaterialPageRoute(builder: (_) => TaskDetailScreen(taskId: t.id)));
        break;
    }
  }

  void _showTaskContextMenu(BuildContext context, WidgetRef ref, {Offset? globalPosition}) {
    final t = task.task;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (globalPosition != null) {
      // Desktop / Web right-click menu
      showMenu(
        context: context,
        position: RelativeRect.fromRect(
          Rect.fromPoints(globalPosition, globalPosition),
          Offset.zero & MediaQuery.of(context).size,
        ),
        items: [
          const PopupMenuItem(value: 'notes', child: Text('View Attached Notes')),
          const PopupMenuItem(value: 'edit', child: Text('Edit Task')),
          const PopupMenuItem(value: 'move', child: Text('Move Task')),
          const PopupMenuItem(value: 'delete', child: Text('Delete Task', style: TextStyle(color: Colors.redAccent))),
        ],
      ).then((value) {
        if (value == 'notes') showTaskNotesSheet(context, ref, taskId: t.id, taskTitle: t.title);
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => NewTaskBottomSheet(taskToEdit: task),
          );
        }
        if (value == 'move') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => UniversalMoveModal(task: task),
          );
        }
        if (value == 'delete') _confirmAndDelete(context, ref);
      });
    } else {
      // Mobile long-press bottom sheet
      showModalBottomSheet(
        context: context,
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        builder: (ctx) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(t.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.attach_file_rounded, color: Colors.indigoAccent),
                title: const Text('View Attached Notes'),
                onTap: () {
                  Navigator.pop(ctx);
                  showTaskNotesSheet(context, ref, taskId: t.id, taskTitle: t.title);
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit_outlined, color: Colors.blueAccent),
                title: const Text('Edit Task'),
                onTap: () {
                  Navigator.pop(ctx);
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => NewTaskBottomSheet(taskToEdit: task),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.swap_horiz_rounded, color: Colors.orangeAccent),
                title: const Text('Move Task'),
                onTap: () {
                  Navigator.pop(ctx);
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => UniversalMoveModal(task: task),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                title: const Text('Delete Task', style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmAndDelete(context, ref);
                },
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _confirmAndDelete(BuildContext context, WidgetRef ref) async {
    final t = task.task;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF161B2E) : Colors.white,
        title: const Text('Delete Task?'),
        content: Text('Permanently remove "${t.title}"?', style: TextStyle(color: isDark ? Colors.white70 : Colors.black87)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white), onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(taskRepositoryProvider).deleteTask(t.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Deleted "${t.title}"'), duration: const Duration(seconds: 2)));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = task.task;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final timeFormatted = _formatTimestamp(t.createdAt);
    final durationStr = '${t.durationValue}${t.durationUnit.name[0]}';
    final impText = _getImportanceShort(t.importanceScore);
    final impColor = _getImportanceColor(t.importanceScore, isDark);
    final urgText = _getUrgencyShort(t.urgencyScore);
    final urgColor = _getUrgencyColor(t.urgencyScore, isDark);

    return GestureDetector(
      onLongPress: () => _showTaskContextMenu(context, ref),
      onSecondaryTapUp: (details) => _showTaskContextMenu(context, ref, globalPosition: details.globalPosition),
      child: InkWell(
        onTap: () => _handleTaskTap(context),
        borderRadius: BorderRadius.circular(8),
        hoverColor: isDark ? Colors.white.withOpacity(0.04) : Colors.grey.shade50,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Line 1: Title & Blocked badge taking maximum width
              Row(
                children: [
                  if (t.isBlocked) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(3),
                        border: Border.all(color: Colors.redAccent.withOpacity(0.4)),
                      ),
                      child: const Text('BLOCKED', style: TextStyle(fontSize: 8.5, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      t.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              // Line 2: Sub-elements (Timestamp, Importance/Urgency tags, and ETT)
              Row(
                children: [
                  Text(
                    timeFormatted,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: isDark ? Colors.grey.shade500 : Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      durationStr,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: impColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(impText, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: impColor)),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
                    decoration: BoxDecoration(
                      color: urgColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(urgText, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: urgColor)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}