import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class PerfectStageModal extends ConsumerStatefulWidget {
  final HydratedTask task;
  const PerfectStageModal({super.key, required this.task});

  @override
  ConsumerState<PerfectStageModal> createState() => _PerfectStageModalState();
}

class _PerfectStageModalState extends ConsumerState<PerfectStageModal> {
  bool _passedQa = true;
  final _debriefController = TextEditingController();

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
                const Text('Stage 5: Perfect & QA Signoff', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ],
            ),
            Text('Task: ${widget.task.task.title}', style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 16),
            RadioListTile<bool>(
              value: true,
              groupValue: _passedQa,
              title: const Text('Passed QA Acceptance (Zero Defects)'),
              onChanged: (v) => setState(() => _passedQa = v!),
            ),
            RadioListTile<bool>(
              value: false,
              groupValue: _passedQa,
              title: const Text('Defect Detected / Return to Plan'),
              onChanged: (v) => setState(() => _passedQa = v!),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _debriefController,
              decoration: InputDecoration(
                labelText: 'Continuous Improvement Debrief', 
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
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _passedQa ? Colors.green : Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 46),
              ),
              onPressed: () async {
                await ref.read(taskRepositoryProvider).completePerfect(
                      widget.task.task.id,
                      _passedQa,
                      _debriefController.text.trim(),
                    );
                if (context.mounted) Navigator.pop(context);
              },
              child: Text(_passedQa ? 'Sign Off & Complete' : 'Trigger Rework in Plan'),
            ),
          ],
        ),
      ),
    );
  }
}