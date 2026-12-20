import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class NewTaskBottomSheet extends ConsumerStatefulWidget {
  final HydratedTask? taskToEdit;
  const NewTaskBottomSheet({super.key, this.taskToEdit});

  @override
  ConsumerState<NewTaskBottomSheet> createState() => _NewTaskBottomSheetState();
}

class _NewTaskBottomSheetState extends ConsumerState<NewTaskBottomSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  int _importance = 1;
  int _urgency = 1;

  @override
  void initState() {
    super.initState();
    final t = widget.taskToEdit?.task;
    _titleController = TextEditingController(text: t?.title ?? '');
    _descController = TextEditingController(text: t?.description ?? '');
    _importance = t?.importanceScore ?? 1;
    _urgency = t?.urgencyScore ?? 1;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  // Exact color matching the task list view importance badges
  Color _getImportanceColor(int score, bool isDark) {
    switch (score) {
      case 0: return isDark ? Colors.white38 : Colors.grey.shade600;
      case 1: return Colors.orangeAccent;
      case 2: return Colors.redAccent;
      default: return Colors.orangeAccent;
    }
  }

  // Exact color matching the task list view urgency badges
  Color _getUrgencyColor(int score, bool isDark) {
    switch (score) {
      case 0: return isDark ? Colors.white38 : Colors.grey.shade600;
      case 1: return Colors.blueAccent;
      case 2: return Colors.purpleAccent;
      default: return Colors.blueAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.taskToEdit != null;
    final previewAction = ref.read(taskRepositoryProvider).calculatePriority(_importance, _urgency);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF161B2E) : Colors.white;
    final labelColor = isDark ? Colors.white70 : Colors.black87;
    final borderColor = isDark ? Colors.white24 : Colors.grey.shade400;

    return Container(
      padding: EdgeInsets.only(
        top: 24,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isEditing ? 'Edit Task' : 'Stage 1: Prioritize Task',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Task Title',
                labelStyle: TextStyle(color: labelColor),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.indigoAccent, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              maxLines: 5,
              minLines: 3,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                labelText: 'Detailed Description / Notes (Paragraphs or Points)',
                alignLabelWithHint: true,
                labelStyle: TextStyle(color: labelColor),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.indigoAccent, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Importance Score:', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            SegmentedButton<int>(
              segments: [
                ButtonSegment(
                  value: 0,
                  label: Text(
                    'Not Important',
                    style: TextStyle(
                      color: _getImportanceColor(0, isDark),
                      fontWeight: _importance == 0 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text(
                    'Important',
                    style: TextStyle(
                      color: _getImportanceColor(1, isDark),
                      fontWeight: _importance == 1 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                ButtonSegment(
                  value: 2,
                  label: Text(
                    'Very Important',
                    style: TextStyle(
                      color: _getImportanceColor(2, isDark),
                      fontWeight: _importance == 2 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
              selected: {_importance},
              onSelectionChanged: (set) => setState(() => _importance = set.first),
            ),
            const SizedBox(height: 14),
            const Text('Urgency Score:', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            SegmentedButton<int>(
              segments: [
                ButtonSegment(
                  value: 0,
                  label: Text(
                    'Not Urgent',
                    style: TextStyle(
                      color: _getUrgencyColor(0, isDark),
                      fontWeight: _urgency == 0 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text(
                    'Urgent',
                    style: TextStyle(
                      color: _getUrgencyColor(1, isDark),
                      fontWeight: _urgency == 1 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                ButtonSegment(
                  value: 2,
                  label: Text(
                    'Very Urgent',
                    style: TextStyle(
                      color: _getUrgencyColor(2, isDark),
                      fontWeight: _urgency == 2 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
              selected: {_urgency},
              onSelectionChanged: (set) => setState(() => _urgency = set.first),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.indigo),
                  const SizedBox(width: 8),
                  Text(
                    'Strategy: ${previewAction.name.toUpperCase()}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () async {
                  final title = _titleController.text.trim();
                  if (title.isEmpty) return;

                  if (isEditing) {
                    await ref.read(taskRepositoryProvider).updateTask(
                          taskId: widget.taskToEdit!.task.id,
                          title: title,
                          description: _descController.text.trim(),
                          importance: _importance,
                          urgency: _urgency,
                        );
                  } else {
                    await ref.read(taskRepositoryProvider).addTask(
                          title: title,
                          description: _descController.text.trim(),
                          importance: _importance,
                          urgency: _urgency,
                          durationValue: 25,
                          durationUnit: DurationUnit.minutes,
                        );
                  }
                  if (context.mounted) Navigator.pop(context);
                },
                child: Text(isEditing ? 'Save Changes' : 'Save', style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}