import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';
import '../modals/five_whys_dialog.dart';

class PerformFocusScreen extends ConsumerStatefulWidget {
  final HydratedTask task;
  const PerformFocusScreen({super.key, required this.task});

  @override
  ConsumerState<PerformFocusScreen> createState() => _PerformFocusScreenState();
}

class _PerformFocusScreenState extends ConsumerState<PerformFocusScreen> {
  late int _remainingSeconds;
  Timer? _timer;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.task.totalMinutes * 60;
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSeconds > 0) {
          setState(() => _remainingSeconds--);
        } else {
          _timer?.cancel();
        }
      });
    }
    setState(() => _isRunning = !_isRunning);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentTask = widget.task;

    final hours = (_remainingSeconds ~/ 3600).toString().padLeft(2, '0');
    final minutes = ((_remainingSeconds % 3600) ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text('Stage 4: Perform Cockpit - ${currentTask.task.title}'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Text(
                '$hours:$minutes:$seconds',
                style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 4),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _toggleTimer,
                    icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                    label: Text(_isRunning ? 'Pause Focus' : 'Start Focus'),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                    onPressed: () async {
                      _timer?.cancel();
                      await ref.read(taskRepositoryProvider).advanceToPerfect(currentTask.task.id);
                      if (context.mounted) Navigator.pop(context);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Complete Perform'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(color: Colors.white24),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Execution Subtasks (WBS):', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: currentTask.subtasks.length,
                  itemBuilder: (context, index) {
                    final st = currentTask.subtasks[index];
                    return CheckboxListTile(
                      dense: true,
                      value: st.isDone,
                      checkColor: Colors.black,
                      activeColor: Colors.tealAccent,
                      title: Text(
                        st.title,
                        style: TextStyle(color: Colors.white, decoration: st.isDone ? TextDecoration.lineThrough : null),
                      ),
                      subtitle: Text('${st.durationValue} ${st.durationUnit.name}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                      onChanged: (_) => ref.read(taskRepositoryProvider).toggleSubtask(st.id, st.isDone),
                    );
                  },
                ),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  minimumSize: const Size(double.infinity, 48),
                ),
                onPressed: () {
                  _timer?.cancel();
                  setState(() => _isRunning = false);
                  showDialog(
                    context: context,
                    builder: (_) => FiveWhysDialog(taskId: currentTask.task.id, taskTitle: currentTask.task.title),
                  );
                },
                icon: const Icon(Icons.warning_amber_rounded),
                label: const Text('Encountered Blocker (5 Whys RCA)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}