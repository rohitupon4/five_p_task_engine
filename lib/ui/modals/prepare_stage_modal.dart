import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class PrepareStageModal extends ConsumerStatefulWidget {
  final HydratedTask task;
  const PrepareStageModal({super.key, required this.task});

  @override
  ConsumerState<PrepareStageModal> createState() => _PrepareStageModalState();
}

class _PrepareStageModalState extends ConsumerState<PrepareStageModal> {
  final _newItemController = TextEditingController();
  bool _isMandatory = true;
  late Set<dynamic> _completedItemIds;
  late List<dynamic> _checklist;

  @override
  void initState() {
    super.initState();
    // 1. Copy checklist into local state
    _checklist = List.from(widget.task.checklist);

    // 2. Pre-populate completed item IDs
    _completedItemIds = widget.task.checklist
        .where((item) => item.isCompleted)
        .map((item) => item.id)
        .toSet();
  }

  @override
  void dispose() {
    _newItemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Dynamically calculate mandatory status using the local list and local set
    final uncompletedMandatory = _checklist
        .where((i) => i.isMandatory && !_completedItemIds.contains(i.id))
        .length;
    final canAdvance = uncompletedMandatory == 0;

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
                const Text(
                  'Stage 3: Prepare Checklist (Concentrate)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Text(
              'Zero-Friction Lock: All mandatory items must be completed before execution.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            ..._checklist.map((item) {
              final isChecked = _completedItemIds.contains(item.id);

              return CheckboxListTile(
                dense: true,
                value: isChecked,
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: item.isMandatory ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                subtitle: Text(item.isMandatory ? 'Mandatory Gate' : 'Optional Context'),
                onChanged: (bool? val) async {
                  if (val == null) return;

                  setState(() {
                    if (val) {
                      _completedItemIds.add(item.id);
                    } else {
                      _completedItemIds.remove(item.id);
                    }
                  });

                  await ref.read(taskRepositoryProvider).toggleChecklistItem(item.id, val);
                },
              );
            }),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newItemController,
                    decoration: InputDecoration(
                      hintText: 'Add prerequisite item',
                      isDense: true,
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
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: () async {
                    final text = _newItemController.text.trim();
                    if (text.isEmpty) return;
                    
                    // 1. Persist to database (returns void)
                    final createdItem = await ref.read(taskRepositoryProvider).addChecklistItem(
                      widget.task.task.id,
                      text,
                      _isMandatory,
                    );
                    
                    // 2. Immediately reflect the new item in local UI state
                    setState(() {
                      _checklist.add(createdItem);
                      _newItemController.clear();
                    });
                  },
                ),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: _isMandatory,
                  onChanged: (v) => setState(() => _isMandatory = v ?? true),
                ),
                const Text('Mark item as Mandatory Prerequisite'),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: canAdvance
                      ? Colors.green
                      : (isDark ? const Color(0xFF232838) : Colors.grey.shade400),
                  foregroundColor: Colors.white,
                ),
                onPressed: canAdvance
                    ? () async {
                        await ref.read(taskRepositoryProvider).advanceToPerform(widget.task.task.id);
                        if (context.mounted) Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  canAdvance
                      ? 'Gate Passed: Enter Perform'
                      : 'Locked ($uncompletedMandatory Mandatory Left)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}