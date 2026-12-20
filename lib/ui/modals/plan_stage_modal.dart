import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class PlanStageModal extends ConsumerStatefulWidget {
  final HydratedTask task;
  const PlanStageModal({super.key, required this.task});

  @override
  ConsumerState<PlanStageModal> createState() => _PlanStageModalState();
}

class _PlanStageModalState extends ConsumerState<PlanStageModal> {
  late int _durationValue;
  late DurationUnit _durationUnit;
  final _subtaskController = TextEditingController();
  int _subtaskDuration = 15;
  DurationUnit _subtaskUnit = DurationUnit.minutes;
  late List<({String id, String title, int durationValue, DurationUnit durationUnit})> _subtasks;

  @override
  void initState() {
    super.initState();
    _durationValue = widget.task.task.durationValue;
    _durationUnit = widget.task.task.durationUnit;
    _subtasks = widget.task.subtasks.map((s) => (id: s.id, title: s.title, durationValue: s.durationValue, durationUnit: s.durationUnit)).toList();
  }

  @override
  Widget build(BuildContext context) {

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
                const Text('Stage 2: Plan & Scope (Concentrate)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            Text('Task: ${widget.task.task.title}', style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    initialValue: _durationValue.toString(),
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Duration', 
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
                      isDense: true
                    ),
                    onChanged: (val) => _durationValue = int.tryParse(val) ?? _durationValue,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: DropdownButtonFormField<DurationUnit>(
                    value: _durationUnit,
                    decoration: InputDecoration(
                      labelText: 'Unit', 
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
                      isDense: true
                    ),
                    items: DurationUnit.values.map((u) => DropdownMenuItem(value: u, child: Text(u.name.toUpperCase()))).toList(),
                    onChanged: (u) => setState(() => _durationUnit = u!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Subtasks (WBS):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: TextField(
                    controller: _subtaskController,
                    decoration: InputDecoration(
                      hintText: 'Subtask title', 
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
                      )
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 50,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Val', 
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
                      )
                    ),
                    onChanged: (v) => _subtaskDuration = int.tryParse(v) ?? 15,
                  ),
                ),
                const SizedBox(width: 6),
                DropdownButton<DurationUnit>(
                  value: _subtaskUnit,
                  isDense: true,
                  items: const [
                    DropdownMenuItem(value: DurationUnit.minutes, child: Text('min')),
                    DropdownMenuItem(value: DurationUnit.hours, child: Text('hr')),
                    DropdownMenuItem(value: DurationUnit.days, child: Text('day')),
                  ],
                  onChanged: (u) => setState(() => _subtaskUnit = u!),
                ),
                IconButton.filled(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    final text = _subtaskController.text.trim();
                    if (text.isEmpty) return;
                    setState(() {
                      _subtasks.add((id: const Uuid().v4(), title: text, durationValue: _subtaskDuration, durationUnit: _subtaskUnit));
                      _subtaskController.clear();
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._subtasks.map((st) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.subdirectory_arrow_right, size: 16),
                  title: Text(st.title),
                  subtitle: Text('${st.durationValue} ${st.durationUnit.name}'),
                  trailing: IconButton(icon: const Icon(Icons.delete_outline, size: 18), onPressed: () => setState(() => _subtasks.remove(st))),
                )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
                onPressed: () async {
                  await ref.read(taskRepositoryProvider).updatePlan(widget.task.task.id, _durationValue, _durationUnit, _subtasks);
                  if (context.mounted) Navigator.pop(context);
                },
                child: const Text('Save Plan & Move to Prepare', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }
}