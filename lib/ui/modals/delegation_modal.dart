import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class DelegationModal extends ConsumerStatefulWidget {
  final HydratedTask task;
  const DelegationModal({super.key, required this.task});

  @override
  ConsumerState<DelegationModal> createState() => _DelegationModalState();
}

class _DelegationModalState extends ConsumerState<DelegationModal> {
  final _assigneeController = TextEditingController();
  final _notesController = TextEditingController();
  final _feedbackController = TextEditingController();
  DelegationType _type = DelegationType.internalTeam;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    final t = widget.task.task;
    if (t.delegationAssignee != null) {
      _assigneeController.text = t.delegationAssignee!;
      _notesController.text = t.delegationNotes ?? '';
      _type = t.delegationType ?? DelegationType.internalTeam;
      _isComplete = t.includeAttachedNotes ?? false;
      _feedbackController.text = t.delegationFeedback ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasExisting = widget.task.task.delegationAssignee != null;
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
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24))
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(hasExisting ? 'Delegation Review' : 'Assign Delegation', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            Text('Task: ${widget.task.task.title}', style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<DelegationType>(
                    title: const Text('Internal Team'),
                    value: DelegationType.internalTeam,
                    groupValue: _type,
                    onChanged: (v) => setState(() => _type = v!),
                  ),
                ),
                Expanded(
                  child: RadioListTile<DelegationType>(
                    title: const Text('External Vendor'),
                    value: DelegationType.externalVendor,
                    groupValue: _type,
                    onChanged: (v) => setState(() => _type = v!),
                  ),
                ),
              ],
            ),
            TextField(
              controller: _assigneeController,
              decoration: InputDecoration(
                labelText: 'Assignee Name / Agency', 
                labelStyle: TextStyle(color: labelColor),
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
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
              controller: _notesController,
              decoration: InputDecoration(
                labelText: 'Handoff Requirements / Specs', 
                labelStyle: TextStyle(color: labelColor),
                hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.indigoAccent, width: 1.5),
                ),
              ),
              maxLines: 2,
            ),
            if (hasExisting) ...[
              const Divider(height: 32),
              CheckboxListTile(
                value: _isComplete,
                title: const Text('Confirmed Delivered & Meets Specs'),
                onChanged: (v) => setState(() => _isComplete = v ?? false),
              ),
              TextField(
                controller: _feedbackController,
                decoration: InputDecoration(
                  labelText: 'Review Feedback', 
                  labelStyle: TextStyle(color: labelColor),
                  hintStyle: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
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
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 46),
              ),
              onPressed: () async {
                final assignee = _assigneeController.text.trim();
                if (assignee.isEmpty) return;

                if (!hasExisting) {
                  await ref.read(taskRepositoryProvider).recordDelegation(
                        taskId: widget.task.task.id,
                        type: _type,
                        assignee: assignee,
                        notes: _notesController.text.trim(),
                      );
                } else {
                  await ref.read(taskRepositoryProvider).confirmDelegationFeedback(
                        taskId: widget.task.task.id,
                        isComplete: _isComplete,
                        feedback: _feedbackController.text.trim(),
                      );
                }
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(hasExisting ? 'Save Review to SQLite' : 'Dispatch Delegation'),
            )
          ],
        ),
      ),
    );
  }
}