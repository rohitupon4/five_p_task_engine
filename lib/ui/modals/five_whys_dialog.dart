import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../state/task_repository.dart';

class FiveWhysDialog extends ConsumerStatefulWidget {
  final String taskId;
  final String taskTitle;
  const FiveWhysDialog({super.key, required this.taskId, required this.taskTitle});

  @override
  ConsumerState<FiveWhysDialog> createState() => _FiveWhysDialogState();
}

class _FiveWhysDialogState extends ConsumerState<FiveWhysDialog> {
  final _reasonController = TextEditingController();
  final List<TextEditingController> _whyControllers = List.generate(5, (_) => TextEditingController());
  final _actionController = TextEditingController();
  RootCauseEnum _category = RootCauseEnum.process;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('5 Whys RCA: ${widget.taskTitle}', style: const TextStyle(fontSize: 18)),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView(
          shrinkWrap: true,
          children: [
            TextField(
              controller: _reasonController,
              decoration: const InputDecoration(labelText: 'Blocker / Obstacle Statement'),
            ),
            const SizedBox(height: 8),
            ...List.generate(5, (i) => TextField(
                  controller: _whyControllers[i],
                  decoration: InputDecoration(labelText: 'Why ${i + 1}?'),
                )),
            const SizedBox(height: 12),
            DropdownButton<RootCauseEnum>(
              value: _category,
              isExpanded: true,
              items: RootCauseEnum.values.map((e) => DropdownMenuItem(value: e, child: Text(e.name.toUpperCase()))).toList(),
              onChanged: (v) => setState(() => _category = v!),
            ),
            TextField(
              controller: _actionController,
              decoration: const InputDecoration(labelText: 'Actionable Countermeasure'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            await ref.read(taskRepositoryProvider).logFiveWhys(
                  taskId: widget.taskId,
                  reason: _reasonController.text,
                  whys: _whyControllers.map((c) => c.text).toList(),
                  cause: _category,
                  countermeasure: _actionController.text,
                );
            if (context.mounted) Navigator.pop(context);
          },
          child: const Text('Save Blocker RCA to SQLite'),
        ),
      ],
    );
  }
}