import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';
import '../common/task_notes_sheet.dart';

class TaskDetailScreen extends ConsumerStatefulWidget {
  final String taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen>
    with TickerProviderStateMixin {
  TabController? _tabController;

  // --- AUTOMATE PLAN STATE ---
  final _autoDescController = TextEditingController();
  final _autoTriggerConditionsController = TextEditingController();
  String _autoTriggerType = 'Webhook / HTTP API Endpoint';
  final _autoJsonController = TextEditingController();
  String _autoEnvLanguage = 'Python (Script / Celery / Airflow)';
  bool _automatePlanInitialized = false;

  // --- DELEGATE PLAN STATE ---
  DelegationType _delegationAssignmentType = DelegationType.internalTeam;
  final _delegateSpecController = TextEditingController();
  final _delegateLinkedNotesController = TextEditingController();
  bool _delegateIncludeNotes = false;
  DateTime? _delegateReviewDeadline;
  bool _delegatePlanInitialized = false;

  // --- CONCENTRATE PLAN STATE ---
  final _ettController = TextEditingController(text: '25');
  DurationUnit _ettUnit = DurationUnit.minutes;
  DateTime? _scheduledDateTime;
  final _subtaskTitleController = TextEditingController();
  final _subtaskDurationController = TextEditingController(text: '15');
  final List<({String id, String title, int durationValue, DurationUnit durationUnit})> _subtasks = [];
  bool _subtasksInitialized = false;
  bool _planInitialized = false;

  // --- PREPARE STATE ---
  final _newPrereqController = TextEditingController();
  bool _newPrereqMandatory = true;
  final Set<String> _completedChecklistIds = {};
  bool _prepareInitialized = false;

  // --- PERFORM TIMER STATE ---
  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isTimerRunning = false;
  bool _timerInitialized = false;

  // --- STAGE 5: PERFECT / QA STATE ---
  String? _qcDecision;
  bool _isSubmitting = false;
  final _goodController = TextEditingController();
  final _lacksController = TextEditingController();
  final _improveController = TextEditingController();
  final _rcaReasonController = TextEditingController();
  final List<TextEditingController> _whyControllers = List.generate(5, (_) => TextEditingController());
  RootCauseEnum _selectedRootCause = RootCauseEnum.process;
  final _countermeasureController = TextEditingController();

  // --- AUTOMATE PERFORM SANDBOX STATE ---
  bool _isSandboxRunning = false;
  String _sandboxOutputLog = 'Sandbox idle. Click "Run Dry-Run Test" to execute simulation pipeline.';

  // --- DELEGATE PERFORM TRACKING STATE ---
  final _escalationController = TextEditingController();

  // --- AUTOMATE PERFECT STATE ---
  final _autoReliabilityController = TextEditingController();
  final Set<String> _autoHealthCheckedIds = {};

  // --- DELEGATE PERFECT STATE ---
  final _delegateAuditNotesController = TextEditingController();
  int _delegatePerformanceRating = 5;
  bool _delegateSpecMet = true;

  bool _tabInitialized = false;
  PriorityEnum? _lastPriority;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    _autoDescController.dispose();
    _autoTriggerConditionsController.dispose();
    _autoJsonController.dispose();
    _delegateSpecController.dispose();
    _delegateLinkedNotesController.dispose();
    _ettController.dispose();
    _subtaskTitleController.dispose();
    _subtaskDurationController.dispose();
    _newPrereqController.dispose();
    _timer?.cancel();
    _goodController.dispose();
    _lacksController.dispose();
    _improveController.dispose();
    _rcaReasonController.dispose();
    for (final c in _whyControllers) {
      c.dispose();
    }
    _countermeasureController.dispose();
    super.dispose();
  }

  int _stageToIndex(StageEnum stage) {
    switch (stage) {
      case StageEnum.prioritize: return 0;
      case StageEnum.plan: return 1;
      case StageEnum.prepare: return 2;
      case StageEnum.perform: return 3;
      case StageEnum.perfect: return 4;
      case StageEnum.finished: return 5;
      default: return 0;
    }
  }

  List<String> _getTabTitles(PriorityEnum p) {
    if (p == PriorityEnum.automate) {
      return ['1. Prioritize', '2. Plan - Audit & Parameters', '3. Prepare - Blueprint', '4. Perform - Sandbox', '5. Perfect - Monitor'];
    } else if (p == PriorityEnum.delegate) {
      return ['1. Prioritize', '2. Plan - Brief & Specs', '3. Prepare - Dispatch', '4. Perform - Track', '5. Perfect - Audit'];
    }
    return ['1. Prioritize', '2. Plan', '3. Prepare', '4. Perform', '5. Perfect'];
  }

  void _initLocalState(HydratedTask ht) {
    final t = ht.task;
    
    if (_lastPriority != t.priorityCategory) {
      _lastPriority = t.priorityCategory;
      final oldController = _tabController;
      _tabController = TabController(length: 5, vsync: this, initialIndex: _stageToIndex(t.currentStage).clamp(0, 4));
      oldController?.dispose();
    }

    if (!_tabInitialized) {
      if ((t.priorityCategory == PriorityEnum.automate || t.priorityCategory == PriorityEnum.delegate) &&
          t.currentStage == StageEnum.prioritize) {
        ref.read(taskRepositoryProvider).advanceStage(t.id, StageEnum.plan);
      }
      _tabController?.index = _stageToIndex(t.currentStage).clamp(0, 4);
      _tabInitialized = true;
    }

    if (!_automatePlanInitialized && t.priorityCategory == PriorityEnum.automate) {
      _autoDescController.text = t.description;
      _autoTriggerConditionsController.text = t.autoTriggerConditions ?? '';
      _autoTriggerType = t.autoTriggerType ?? 'Webhook / HTTP API Endpoint';
      _autoJsonController.text = t.autoInputSchema ?? '{\n  "task_id": "${t.id}",\n  "status": "ready"\n}';
      _autoEnvLanguage = t.autoExecutionEnvironment ?? 'Python (Script / Celery / Airflow)';
      _automatePlanInitialized = true;
    }

    if (!_delegatePlanInitialized && t.priorityCategory == PriorityEnum.delegate) {
      _delegationAssignmentType = t.delegationType ?? DelegationType.internalTeam;
      _delegateSpecController.text = t.delegateDeliverableSpecs ?? '';
      _delegateLinkedNotesController.text = t.delegateLinkedNotes ?? '';
      _delegateIncludeNotes = t.includeAttachedNotes;
      _delegateReviewDeadline = t.delegateReviewDeadline ?? t.scheduledAt;
      _delegatePlanInitialized = true;
    }

    if (!_subtasksInitialized) {
      _subtasks.clear();
      for (final s in ht.subtasks) {
        _subtasks.add((id: s.id, title: s.title, durationValue: s.durationValue, durationUnit: s.durationUnit));
      }
      _subtasksInitialized = true;
    }

    if (!_planInitialized) {
      _ettController.text = t.durationValue.toString();
      _ettUnit = t.durationUnit;
      _scheduledDateTime = t.scheduledAt;
      _planInitialized = true;
    }

    final dbCompleted = ht.checklist.where((c) => c.isCompleted).map((c) => c.id).toSet();
    if (!_prepareInitialized) {
      _completedChecklistIds.addAll(dbCompleted);
      _prepareInitialized = true;
    } else {
      _completedChecklistIds.retainAll(ht.checklist.map((c) => c.id));
      _completedChecklistIds.addAll(dbCompleted);
    }

    if (!_timerInitialized) {
      _remainingSeconds = t.durationValue * (t.durationUnit == DurationUnit.hours ? 3600 : 60);
      _timerInitialized = true;
    }
  }

  void _toggleTimer() {
    if (_isTimerRunning) {
      _timer?.cancel();
      setState(() => _isTimerRunning = false);
    } else {
      if (_remainingSeconds <= 0) return;
      setState(() => _isTimerRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_remainingSeconds > 0) {
          setState(() => _remainingSeconds--);
        } else {
          timer.cancel();
          setState(() => _isTimerRunning = false);
        }
      });
    }
  }

  String _formatTimerSeconds(int totalSeconds) {
    final m = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _pickDateTime(BuildContext context, {bool isDelegate = false}) async {
    final now = DateTime.now();
    final currentVal = isDelegate ? _delegateReviewDeadline : _scheduledDateTime;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: currentVal ?? now,
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate == null || !mounted) return;
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(currentVal ?? now),
    );
    if (pickedTime == null || !mounted) return;
    setState(() {
      final combined = DateTime(pickedDate.year, pickedDate.month, pickedDate.day, pickedTime.hour, pickedTime.minute);
      if (isDelegate) {
        _delegateReviewDeadline = combined;
      } else {
        _scheduledDateTime = combined;
      }
    });
  }

  Future<void> _handleQcPassed(String taskId) async {
    setState(() => _isSubmitting = true);
    try {
      final debrief = StringBuffer()
        ..writeln('[QC PASSED REVIEW]')
        ..writeln('  What was good: ${_goodController.text.trim().isEmpty ? "None specified" : _goodController.text.trim()}')
        ..writeln('  What lacked: ${_lacksController.text.trim().isEmpty ? "None specified" : _lacksController.text.trim()}')
        ..writeln('  What can improve: ${_improveController.text.trim().isEmpty ? "None specified" : _improveController.text.trim()}');
      await ref.read(taskRepositoryProvider).completePerfect(
            taskId,
            true,
            debrief.toString().trim(),
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Quality Control passed! Task archived as finished.'), backgroundColor: Colors.green),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to complete review: $e'), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _handleQcFailed(HydratedTask ht) async {
    final trigger = _rcaReasonController.text.trim();
    final countermeasure = _countermeasureController.text.trim();
    if (trigger.isEmpty || countermeasure.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill out the failure trigger and countermeasure.')),
      );
      return;
    }
    setState(() => _isSubmitting = true);
    try {
      final whys = _whyControllers.map((c) => c.text.trim().isEmpty ? 'Not specified' : c.text.trim()).toList();
      final repo = ref.read(taskRepositoryProvider);
      await repo.logFiveWhys(
        taskId: ht.task.id,
        reason: trigger,
        whys: whys,
        cause: _selectedRootCause,
        countermeasure: countermeasure,
      );
      await repo.completePerfect(
        ht.task.id,
        false,
        'QC FAILED (5 Whys Active)\nRoot Cause (Why 5): ${whys[4]}\nCountermeasure: $countermeasure',
      );
      await repo.addTask(
        title: '[RCA Action] $countermeasure',
        description: 'Spawned from 5 Whys RCA on "${ht.task.title}".\nRoot Cause: ${whys[4]}\nTrigger: $trigger',
        importance: 2,
        urgency: 2,
        durationValue: 25,
        durationUnit: DurationUnit.minutes,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('5 Whys logged. Created urgent task: "[RCA Action] $countermeasure"'), backgroundColor: Colors.indigoAccent, duration: const Duration(seconds: 3)),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to submit 5 Whys: $e'), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(taskRepositoryProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF161B2E) : Colors.white;
    final cardColor = isDark ? const Color(0xFF1E2438) : Colors.grey.shade50;
    final borderColor = isDark ? Colors.white12 : Colors.grey.shade200;

    return StreamBuilder<HydratedTask?>(
      stream: repo.watchTaskById(widget.taskId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == null) {
          return Scaffold(appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent), body: const Center(child: CircularProgressIndicator()));
        }
        final hydratedTask = snapshot.data!;
        final t = hydratedTask.task;
        final isTaskFinished = t.currentStage == StageEnum.finished;
        final currentActiveIdx = isTaskFinished ? 5 : _stageToIndex(t.currentStage);
        _initLocalState(hydratedTask);

        final tabTitles = _getTabTitles(t.priorityCategory);

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black87)),
                Text(
                  isTaskFinished ? 'COMPLETED & ARCHIVED' : '${t.priorityCategory.name.toUpperCase()} • STAGE: ${t.currentStage.name.toUpperCase()}',
                  style: TextStyle(fontSize: 11, color: isTaskFinished ? Colors.greenAccent : Colors.indigoAccent, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.attach_file_rounded, color: Colors.indigoAccent),
                tooltip: 'Attached Notes',
                onPressed: () => showTaskNotesSheet(context, ref, taskId: t.id, taskTitle: t.title),
              ),
              const SizedBox(width: 8),
            ],
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: isTaskFinished ? Colors.greenAccent : Colors.indigoAccent,
              dividerColor: Colors.transparent,
              labelColor: isDark ? Colors.white : Colors.indigo,
              unselectedLabelColor: isDark ? Colors.white38 : Colors.black45,
              onTap: (targetIndex) {
                if (targetIndex > currentActiveIdx && !isTaskFinished) {
                  _tabController?.animateTo(_tabController!.previousIndex);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Stage ${targetIndex + 1} is locked until Stage ${currentActiveIdx + 1} completes.')),
                  );
                }
              },
              tabs: List.generate(5, (i) => _buildTab(tabTitles[i], i, currentActiveIdx, isTaskFinished)),
            ),
          ),
          body: TabBarView(
            controller: _tabController,
            children: [
              _wrapStage(0, currentActiveIdx, isTaskFinished, surfaceColor, borderColor, isDark,
                  _buildPrioritizeReadonlyStage(hydratedTask, isDark, surfaceColor, borderColor)),
              _wrapStage(1, currentActiveIdx, isTaskFinished, surfaceColor, borderColor, isDark,
                  _buildPlanStage(hydratedTask, currentActiveIdx == 1 && !isTaskFinished, surfaceColor, cardColor, borderColor, isDark)),
              _wrapStage(2, currentActiveIdx, isTaskFinished, surfaceColor, borderColor, isDark,
                  _buildPrepareStage(hydratedTask, currentActiveIdx == 2 && !isTaskFinished, surfaceColor, cardColor, borderColor, isDark)),
              _wrapStage(3, currentActiveIdx, isTaskFinished, surfaceColor, borderColor, isDark,
                  _buildPerformStage(hydratedTask, currentActiveIdx == 3 && !isTaskFinished, surfaceColor, cardColor, borderColor, isDark)),
              _wrapStage(4, currentActiveIdx, isTaskFinished, surfaceColor, borderColor, isDark,
                  _buildPerfectStage(hydratedTask, currentActiveIdx == 4 && !isTaskFinished, surfaceColor, cardColor, borderColor, isDark)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTab(String title, int tabIdx, int currentActiveIdx, bool isTaskFinished) {
    final isPast = isTaskFinished || tabIdx < currentActiveIdx;
    final isActive = !isTaskFinished && tabIdx == currentActiveIdx;
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title),
          const SizedBox(width: 5),
          if (isPast) const Icon(Icons.check_circle_rounded, size: 12, color: Colors.greenAccent)
          else if (isActive) const Icon(Icons.play_circle_fill_rounded, size: 12, color: Colors.indigoAccent)
          else const Icon(Icons.lock_outline_rounded, size: 12, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _wrapStage(int stageIdx, int currentActiveIdx, bool isFinished, Color surface, Color border, bool isDark, Widget activeContent) {
    if (!isFinished && stageIdx > currentActiveIdx) {
      return Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450),
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.orangeAccent.withOpacity(0.12), shape: BoxShape.circle), child: const Icon(Icons.lock_rounded, size: 36, color: Colors.orangeAccent)),
              const SizedBox(height: 16),
              const Text('Stage Locked', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Text('Complete Stage ${currentActiveIdx + 1} before accessing this phase of the pipeline.', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: isDark ? Colors.white60 : Colors.black54)),
            ],
          ),
        ),
      );
    }
    return activeContent;
  }

  // --- STAGE 1: PRIORITIZE ---
  Widget _buildPrioritizeReadonlyStage(HydratedTask ht, bool isDark, Color surface, Color border) {
    final t = ht.task;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildHeader('Stage 1: Prioritize & Triage', 'Completed stage (Read-Only triage matrix summary).'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRow('Title', t.title, isDark),
              const Divider(height: 24),
              _buildRow('Description', t.description.isEmpty ? 'None' : t.description, isDark),
              const Divider(height: 24),
              _buildRow('Importance Score', '${t.importanceScore} / 2', isDark),
              const Divider(height: 24),
              _buildRow('Urgency Score', '${t.urgencyScore} / 2', isDark),
              const Divider(height: 24),
              _buildRow('Matrix Strategy', t.priorityCategory.name.toUpperCase(), isDark, highlight: true),
            ],
          ),
        ),
      ],
    );
  }

  // --- STAGE 2: PLAN ---
  Widget _buildPlanStage(HydratedTask ht, bool isActive, Color surface, Color card, Color border, bool isDark) {
    final t = ht.task;

    if (t.priorityCategory == PriorityEnum.automate) {
      if (!isActive) {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildHeader('Stage 2: Plan - Audit & Parameters', 'Completed Plan (Read-Only)'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRow('Automated Description', t.description.isEmpty ? 'None' : t.description, isDark),
                  const Divider(height: 24),
                  _buildRow('Trigger Conditions', t.autoTriggerConditions ?? 'None', isDark),
                  const Divider(height: 24),
                  _buildRow('Trigger Type', t.autoTriggerType ?? 'Not specified', isDark, highlight: true),
                  const Divider(height: 24),
                  _buildRow('Execution Environment', t.autoExecutionEnvironment ?? 'Not specified', isDark),
                ],
              ),
            ),
          ],
        );
      }
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 2: Plan - Audit & Parameters', 'Configure the automation target, triggers, schema, and environment.'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1. Describe what needs to be automated', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(controller: _autoDescController, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder())),
                const SizedBox(height: 16),
                const Text('2. Trigger Conditions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(controller: _autoTriggerConditionsController, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'e.g., When webhook hits endpoint')),
                const SizedBox(height: 16),
                const Text('3. Trigger Type Selection', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _autoTriggerType,
                  decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
                  items: [
                    'Webhook', 'Webhook / HTTP API Endpoint',
                    'Scheduled Cron', 'Scheduled Cron / Time Interval',
                    'File Watcher', 'File System Watcher',
                    'CLI Script', 'CLI / Shell Command',
                    'Message Queue / Pub-Sub', 'Email Inbound', 'Database Polling'
                  ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => _autoTriggerType = v!),
                ),
                const SizedBox(height: 16),
                const Text('4. Input JSON Data (Payload Schema)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(controller: _autoJsonController, maxLines: 4, style: const TextStyle(fontFamily: 'monospace', fontSize: 12), decoration: const InputDecoration(border: OutlineInputBorder())),
                const SizedBox(height: 16),
                const Text('5. Execution Environment (Target Runtime)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _autoEnvLanguage,
                  decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
                  items: [
                    'Python', 'Python (Script / Celery / Airflow)',
                    'Node.js/JS', 'Node.js / TypeScript',
                    'Bash Script', 'Bash / Shell Script',
                    'Go', 'Go (Golang Binary)', 'Rust',
                    'n8n / Zapier / Make.com Workflow', 'Serverless Function (AWS Lambda)', 'Docker Container / K8s Job'
                  ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                  onChanged: (v) => setState(() => _autoEnvLanguage = v!),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Lock Automate Plan & Advance to Prepare'),
                  onPressed: () async {
                    await ref.read(taskRepositoryProvider).updateAutomateAudit(
                          taskId: t.id,
                          triggerType: _autoTriggerType,
                          inputSchema: _autoJsonController.text.trim(),
                          triggerConditions: _autoTriggerConditionsController.text.trim(),
                          executionEnvironment: _autoEnvLanguage,
                        );
                    _tabController?.animateTo(2);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Automate plan locked! Advanced to Blueprint.')));
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (t.priorityCategory == PriorityEnum.delegate) {
      if (!isActive) {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildHeader('Stage 2: Plan - Brief & Specs', 'Completed Plan (Read-Only)'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRow('Assignment Type', (_delegationAssignmentType == DelegationType.internalTeam ? 'Internal Team' : 'External Vendor'), isDark),
                  const Divider(height: 24),
                  _buildRow('Core Deliverable Spec', t.delegateDeliverableSpecs?.isEmpty ?? true ? 'None' : t.delegateDeliverableSpecs!, isDark),
                  const Divider(height: 24),
                  _buildRow('Include Attached Notes', (t.includeAttachedNotes ) ? 'Yes' : 'No', isDark),
                  const Divider(height: 24),
                  _buildRow('Review Deadline', t.delegateReviewDeadline != null ? '${t.delegateReviewDeadline!.year}-${t.delegateReviewDeadline!.month.toString().padLeft(2, '0')}-${t.delegateReviewDeadline!.day.toString().padLeft(2, '0')}' : 'Not set', isDark, highlight: true),
                ],
              ),
            ),
          ],
        );
      }
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 2: Plan - Brief & Specs', 'Define assignment type, deliverable specs, linked references, and deadline.'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1. Assignment Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Row(
                  children: [
                    Expanded(child: RadioListTile<DelegationType>(title: const Text('Internal Team'), value: DelegationType.internalTeam, groupValue: _delegationAssignmentType, onChanged: (v) => setState(() => _delegationAssignmentType = v!))),
                    Expanded(child: RadioListTile<DelegationType>(title: const Text('External Vendor'), value: DelegationType.externalVendor, groupValue: _delegationAssignmentType, onChanged: (v) => setState(() => _delegationAssignmentType = v!))),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('2. Core Deliverable Spec', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(controller: _delegateSpecController, maxLines: 4, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Specify exact output format & criteria...')),
                const SizedBox(height: 16),
                const Text('3. Linked Reference Material', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(controller: _delegateLinkedNotesController, maxLines: 2, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Reference notes or links...')),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _delegateIncludeNotes,
                  title: const Text('Include attached notes as reference material for delegation', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  onChanged: (val) => setState(() => _delegateIncludeNotes = val ?? false),
                ),
                const SizedBox(height: 16),
                const Text('4. Deadline for Review', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                InkWell(
                  onTap: () => _pickDateTime(context, isDelegate: true),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(border: Border.all(color: border), borderRadius: BorderRadius.circular(8), color: card),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.event_note_rounded, size: 18, color: Colors.orangeAccent),
                            const SizedBox(width: 10),
                            Text(
                              _delegateReviewDeadline == null
                                  ? 'Select Review Deadline'
                                  : '${_delegateReviewDeadline!.year}-${_delegateReviewDeadline!.month.toString().padLeft(2, '0')}-${_delegateReviewDeadline!.day.toString().padLeft(2, '0')} at ${_delegateReviewDeadline!.hour.toString().padLeft(2, '0')}:${_delegateReviewDeadline!.minute.toString().padLeft(2, '0')}',
                              style: TextStyle(color: _delegateReviewDeadline == null ? (isDark ? Colors.white38 : Colors.grey) : (isDark ? Colors.white : Colors.black87), fontWeight: _delegateReviewDeadline == null ? FontWeight.normal : FontWeight.w600),
                            ),
                          ],
                        ),
                        const Icon(Icons.arrow_drop_down),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Lock Delegate Brief & Advance to Prepare'),
                  onPressed: () async {
                    await ref.read(taskRepositoryProvider).updateDelegateSpecs(
                          taskId: t.id,
                          type: _delegationAssignmentType,
                          specs: _delegateSpecController.text.trim(),
                          linkedNotes: _delegateLinkedNotesController.text.trim(),
                          includeAttachedNotes: _delegateIncludeNotes,
                          reviewDeadline: _delegateReviewDeadline,
                        );
                    _tabController?.animateTo(2);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delegate brief locked! Advanced to Dispatch.')));
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Concentrate Plan
    if (!isActive) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 2: Plan', 'Completed Plan (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow('Subtasks Count', '${_subtasks.length} subtask(s)', isDark),
                const Divider(height: 24),
                _buildRow('Scheduled Execution', t.scheduledAt != null ? '${t.scheduledAt!.year}-${t.scheduledAt!.month.toString().padLeft(2, '0')}-${t.scheduledAt!.day.toString().padLeft(2, '0')}' : 'Not Scheduled', isDark),
                const Divider(height: 24),
                _buildRow('Estimated Turnaround Time (ETT)', '${t.durationValue} ${t.durationUnit.name.toUpperCase()}', isDark, highlight: true),
              ],
            ),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildHeader('Stage 2: Plan', 'Build subtasks, schedule execution, and set Estimated Turnaround Time (ETT).'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('1. Subtasks Breakdown (${_subtasks.length}):', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(flex: 3, child: TextField(controller: _subtaskTitleController, decoration: const InputDecoration(hintText: 'Subtask name', isDense: true, border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  Expanded(flex: 1, child: TextField(controller: _subtaskDurationController, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'Min', isDense: true, border: OutlineInputBorder()))),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    icon: const Icon(Icons.add),
                    onPressed: () async {
                      final title = _subtaskTitleController.text.trim();
                      final dur = int.tryParse(_subtaskDurationController.text.trim()) ?? 15;
                      if (title.isEmpty) return;
                      final newId = const Uuid().v4();
                      setState(() {
                        _subtasks.add((id: newId, title: title, durationValue: dur, durationUnit: DurationUnit.minutes));
                        _subtaskTitleController.clear();
                      });
                      await ref.read(taskRepositoryProvider).addSubtaskInstant(taskId: t.id, id: newId, title: title, durationValue: dur);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ..._subtasks.asMap().entries.map((entry) {
                final idx = entry.key;
                final st = entry.value;
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(10), border: Border.all(color: border)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(st.title, style: TextStyle(fontWeight: FontWeight.w500, color: isDark ? Colors.white : Colors.black87))),
                      Text('${st.durationValue}m', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigoAccent)),
                      IconButton(
                        icon: const Icon(Icons.close, size: 16, color: Colors.redAccent),
                        onPressed: () async {
                          setState(() => _subtasks.removeAt(idx));
                          await ref.read(taskRepositoryProvider).deleteSubtaskInstant(st.id);
                        },
                      ),
                    ],
                  ),
                );
              }),
              const Divider(height: 32),
              const Text('2. Schedule Execution Date & Time', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _pickDateTime(context),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(border: Border.all(color: border), borderRadius: BorderRadius.circular(8), color: card),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.event_note_rounded, size: 18, color: Colors.indigoAccent),
                          const SizedBox(width: 10),
                          Text(
                            _scheduledDateTime == null
                                ? 'Select Date & Time (Optional)'
                                : '${_scheduledDateTime!.year}-${_scheduledDateTime!.month.toString().padLeft(2, '0')}-${_scheduledDateTime!.day.toString().padLeft(2, '0')} at ${_scheduledDateTime!.hour.toString().padLeft(2, '0')}:${_scheduledDateTime!.minute.toString().padLeft(2, '0')}',
                            style: TextStyle(color: _scheduledDateTime == null ? (isDark ? Colors.white38 : Colors.grey) : (isDark ? Colors.white : Colors.black87), fontWeight: _scheduledDateTime == null ? FontWeight.normal : FontWeight.w600),
                          ),
                        ],
                      ),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ),
              const Divider(height: 32),
              const Text('3. Estimated Turnaround Time (ETT) for Task', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(flex: 2, child: TextField(controller: _ettController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'ETT Duration', border: OutlineInputBorder(), isDense: true))),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<DurationUnit>(
                      value: _ettUnit,
                      decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
                      items: const [DropdownMenuItem(value: DurationUnit.minutes, child: Text('Minutes')), DropdownMenuItem(value: DurationUnit.hours, child: Text('Hours'))],
                      onChanged: (v) => setState(() => _ettUnit = v ?? DurationUnit.minutes),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Lock Plan & Advance to Prepare'),
                onPressed: () async {
                  final ett = int.tryParse(_ettController.text.trim()) ?? 25;
                  await ref.read(taskRepositoryProvider).updatePlan(t.id, ett, _ettUnit, List.from(_subtasks), scheduledAt: _scheduledDateTime);
                  _tabController?.animateTo(2);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- STAGE 3: PREPARE (Restored Prerequisites addition & Checklist Management) ---
  // --- STAGE 3: PREPARE (Fully Checkable & Uncheckable across Concentrate, Automate, & Delegate) ---
  Widget _buildPrepareStage(HydratedTask ht, bool isActive, Color surface, Color card, Color border, bool isDark) {
    final t = ht.task;
    final uncompletedMandatory = ht.checklist.where((i) => i.isMandatory && !_completedChecklistIds.contains(i.id)).length;
    final canAdvance = uncompletedMandatory == 0;

    // 1. AUTOMATE PREPARE STAGE (Blueprint & Pre-Flight Gate)
    if (t.priorityCategory == PriorityEnum.automate) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 3: Prepare - Blueprint & Pre-Flight', isActive ? 'Review technical blueprint and verify environment dependencies.' : 'Completed Preparation (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1. Technical Script & Architecture Blueprint', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(10), border: Border.all(color: border)),
                  child: SelectableText(
                    t.aiAutomationBlueprint ?? 'No AI blueprint generated yet. Use the AI workbench in task list or generate below.',
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 12, height: 1.4),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('2. Pre-Flight Verification Checklist', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                if (ht.checklist.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text('No pre-flight checks defined.', style: TextStyle(color: isDark ? Colors.white38 : Colors.grey)),
                  )
                else
                  ...ht.checklist.map((item) {
                    final isChecked = _completedChecklistIds.contains(item.id);
                    return CheckboxListTile(
                      dense: true,
                      value: isChecked,
                      title: Text(item.title, style: TextStyle(fontWeight: item.isMandatory ? FontWeight.bold : FontWeight.normal)),
                      subtitle: Text(item.isMandatory ? 'Mandatory Gate' : 'Optional Context'),
                      onChanged: isActive ? (bool? val) async {
                        if (val == null) return;
                        setState(() {
                          if (val) {
                            _completedChecklistIds.add(item.id);
                          } else {
                            _completedChecklistIds.remove(item.id);
                          }
                        });
                        // Pass the explicit new boolean state (val) so it unchecks/checks reliably
                        await ref.read(taskRepositoryProvider).toggleChecklistItem(item.id, !val);
                      } : null,
                    );
                  }),
                if (isActive) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: canAdvance ? Colors.teal : Colors.grey,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    icon: Icon(canAdvance ? Icons.rocket_launch_rounded : Icons.lock_rounded),
                    label: Text(canAdvance ? 'Pre-Flight Cleared: Proceed to Sandbox Deploy' : 'Locked ($uncompletedMandatory Mandatory Pre-Flight Left)'),
                    onPressed: canAdvance ? () async {
                      await ref.read(taskRepositoryProvider).advanceToPerform(t.id);
                      _tabController?.animateTo(3);
                    } : null,
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 2. DELEGATE PREPARE STAGE (Dispatch Contract & Handoff)
    if (t.priorityCategory == PriorityEnum.delegate) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 3: Prepare - Dispatch Contract', isActive ? 'Review bundled specs, select handoff channel, and lock assignment.' : 'Completed Preparation (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow('Assignment Type', t.delegationType?.name.toUpperCase() ?? 'INTERNAL TEAM', isDark),
                const Divider(height: 24),
                _buildRow('Deliverable Specs', t.delegateDeliverableSpecs?.isEmpty ?? true ? 'None specified' : t.delegateDeliverableSpecs!, isDark),
                const Divider(height: 24),
                _buildRow('Linked Reference Notes', t.delegateLinkedNotes?.isEmpty ?? true ? 'None' : t.delegateLinkedNotes!, isDark),
                const Divider(height: 24),
                _buildRow('Include Attached Notes', (t.includeAttachedNotes ?? false) ? 'Enabled' : 'Disabled', isDark),
                const Divider(height: 24),
                _buildRow('Review Deadline', t.delegateReviewDeadline != null ? '${t.delegateReviewDeadline!.year}-${t.delegateReviewDeadline!.month.toString().padLeft(2, '0')}-${t.delegateReviewDeadline!.day.toString().padLeft(2, '0')}' : 'Not set', isDark, highlight: true),
                if (isActive) ...[
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                    icon: const Icon(Icons.handshake_rounded),
                    label: const Text('Lock Dispatch Contract & Enter Track'),
                    onPressed: () async {
                      await ref.read(taskRepositoryProvider).advanceToPerform(t.id);
                      _tabController?.animateTo(3);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delegation dispatched and locked!')));
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 3. CONCENTRATE PREPARE STAGE (Standard Prerequisite Checklist - Fully Checkable/Uncheckable)
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(
                  'Stage 3: Prepare Checklist',
                  isActive
                      ? 'Zero-Friction Lock: All mandatory items must be completed before execution.'
                      : 'Completed Preparation (Read-Only)',
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: border),
                  ),
                  child: Column(
                    children: [
                      if (ht.checklist.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'No prerequisite checklist items defined.',
                            style: TextStyle(color: isDark ? Colors.white38 : Colors.grey),
                          ),
                        )
                      else
                        ...ht.checklist.map((item) {
                          final isChecked = _completedChecklistIds.contains(item.id);
                          return CheckboxListTile(
                            dense: true,
                            value: isChecked,
                            title: Text(
                              item.title,
                              style: TextStyle(
                                fontWeight: item.isMandatory ? FontWeight.bold : FontWeight.normal,
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                            ),
                            subtitle: Text(
                              item.isMandatory ? 'Mandatory Gate' : 'Optional Context',
                              style: TextStyle(
                                color: item.isMandatory ? Colors.redAccent : (isDark ? Colors.white38 : Colors.grey),
                                fontSize: 12,
                              ),
                            ),
                            secondary: isActive
                                ? IconButton(
                                    icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.redAccent),
                                    tooltip: 'Remove prerequisite',
                                    splashRadius: 18,
                                    onPressed: () async {
                                      setState(() {
                                        _completedChecklistIds.remove(item.id);
                                      });
                                      await ref.read(taskRepositoryProvider).deleteChecklistItem(item.id);
                                    },
                                  )
                                : null,
                            onChanged: isActive
                                ? (bool? val) async {
                                    if (val == null) return;
                                    setState(() {
                                      if (val) {
                                        _completedChecklistIds.add(item.id);
                                      } else {
                                        _completedChecklistIds.remove(item.id);
                                      }
                                    });
                                    // Inverting item.isCompleted or tracking current isChecked state ensures correct toggle
                                    await ref.read(taskRepositoryProvider).toggleChecklistItem(item.id, !val);
                                  }
                                : null,
                          );
                        }),
                      if (isActive) ...[
                        const Divider(height: 1),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _newPrereqController,
                                      decoration: const InputDecoration(
                                        hintText: 'Add prerequisite item',
                                        isDense: true,
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  IconButton.filled(
                                    icon: const Icon(Icons.add),
                                    onPressed: () async {
                                      final text = _newPrereqController.text.trim();
                                      if (text.isEmpty) return;
                                      final created = await ref.read(taskRepositoryProvider).addChecklistItem(
                                            ht.task.id,
                                            text,
                                            _newPrereqMandatory,
                                          );
                                      if (mounted) {
                                        setState(() {
                                          _completedChecklistIds.remove(created.id);
                                          _newPrereqController.clear();
                                        });
                                      }
                                    },
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Checkbox(
                                    value: _newPrereqMandatory,
                                    onChanged: (v) => setState(() => _newPrereqMandatory = v ?? true),
                                  ),
                                  const Text('Mark item as Mandatory Prerequisite', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(
                              canAdvance ? Icons.check_circle_rounded : Icons.lock_rounded,
                              color: canAdvance ? Colors.greenAccent : Colors.orangeAccent,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                canAdvance
                                    ? 'All mandatory preparation gates passed.'
                                    : '$uncompletedMandatory mandatory prerequisite(s) remaining.',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white70 : Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isActive)
          Container(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(top: BorderSide(color: border)),
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: canAdvance ? Colors.green : (isDark ? const Color(0xFF232838) : Colors.grey.shade400),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: canAdvance
                  ? () async {
                      await ref.read(taskRepositoryProvider).advanceToPerform(ht.task.id);
                      _tabController?.animateTo(3);
                    }
                  : null,
              child: Text(
                canAdvance ? 'Gate Passed: Enter Perform' : 'Locked ($uncompletedMandatory Mandatory Left)',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  // --- STAGE 4: PERFORM ---
  // --- STAGE 5 / PERFORM STAGE (Tailored for Automate, Delegate, & Concentrate) ---
  Widget _buildPerformStage(HydratedTask ht, bool isActive, Color surface, Color card, Color border, bool isDark) {
    final t = ht.task;

    // 1. AUTOMATE PERFORM STAGE: Sandbox & Execution Runner
    if (t.priorityCategory == PriorityEnum.automate) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 4: Perform - Sandbox & Execution', isActive ? 'Execute script/webhook in isolated sandbox and monitor console output.' : 'Completed Sandbox Session (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Execution Status:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _isSandboxRunning ? Colors.amber.withOpacity(0.2) : Colors.teal.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: _isSandboxRunning ? Colors.amber : Colors.teal),
                      ),
                      child: Text(
                        _isSandboxRunning ? 'RUNNING SANDBOX...' : 'READY / IDLE',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: _isSandboxRunning ? Colors.amber.shade700 : Colors.teal),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('Live Console / Output Log Viewer:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  height: 180,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: isDark ? const Color(0xFF0F172A) : Colors.grey.shade900, borderRadius: BorderRadius.circular(10)),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      _sandboxOutputLog,
                      style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: Colors.tealAccent, height: 1.4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                if (isActive) ...[
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white, minimumSize: const Size(0, 46)),
                          icon: _isSandboxRunning
                              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Icon(Icons.play_arrow_rounded),
                          label: Text(_isSandboxRunning ? 'Executing...' : 'Run Dry-Run Test'),
                          onPressed: _isSandboxRunning ? null : () async {
                            setState(() {
                              _isSandboxRunning = true;
                              _sandboxOutputLog = '[INFO] Initializing sandbox environment for "${t.title}"...\n[INFO] Injecting payload schema and connecting runtime...\n';
                            });
                            await Future.delayed(const Duration(seconds: 2));
                            if (mounted) {
                              setState(() {
                                _isSandboxRunning = false;
                                _sandboxOutputLog += '[SUCCESS] Dry-run executed successfully.\n[OUTPUT] HTTP 200 OK - Response payload validated.\n[READY] Sandbox verified. Proceed to Monitor stage.';
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(minimumSize: const Size(0, 46)),
                        onPressed: () => setState(() => _sandboxOutputLog = 'Sandbox reset. Ready for new test run.'),
                        child: const Text('Clear Logs'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Deploy Verified & Advance to Perfect (Monitor)'),
                    onPressed: () async {
                      await ref.read(taskRepositoryProvider).advanceToPerfect(t.id);
                      _tabController?.animateTo(4);
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 2. DELEGATE PERFORM STAGE: Tracking & Handoff Monitor
    if (t.priorityCategory == PriorityEnum.delegate) {
      final reviewDeadline = t.delegateReviewDeadline;
      final timeLeft = reviewDeadline != null ? reviewDeadline.difference(DateTime.now()) : null;
      final isOverdue = timeLeft != null && timeLeft.isNegative;

      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 4: Perform - Tracking & Handoff', isActive ? 'Monitor review deadlines, milestone subtasks, and escalation logs.' : 'Completed Tracking Session (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Review Deadline Countdown:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isOverdue ? Colors.red.withOpacity(0.15) : Colors.orange.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: isOverdue ? Colors.red : Colors.orangeAccent),
                      ),
                      child: Text(
                        reviewDeadline == null
                            ? 'No Deadline Set'
                            : (isOverdue ? 'OVERDUE' : '${timeLeft!.inDays}d ${timeLeft.inHours % 24}h remaining'),
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: isOverdue ? Colors.redAccent : Colors.orange.shade800),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text('Milestones & Subtasks Progress (${ht.subtasks.where((s) => s.isDone).length}/${ht.subtasks.length}):', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                if (ht.subtasks.isEmpty)
                  Text('No milestones or subtasks defined.', style: TextStyle(color: isDark ? Colors.white38 : Colors.grey, fontSize: 12))
                else
                  ...ht.subtasks.map((st) => CheckboxListTile(
                        dense: true,
                        value: st.isDone,
                        title: Text(st.title, style: TextStyle(decoration: st.isDone ? TextDecoration.lineThrough : null)),
                        subtitle: Text('${st.durationValue}m'),
                        onChanged: isActive ? (_) async {
                          await ref.read(taskRepositoryProvider).toggleSubtask(st.id, st.isDone);
                        } : null,
                      )),
                const Divider(height: 24),
                const Text('Blocker Escalation / Follow-Up Log:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 6),
                TextField(
                  controller: _escalationController,
                  maxLines: 2,
                  readOnly: !isActive,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Log vendor delay, blocker, or communication follow-up...'),
                ),
                if (isActive) ...[
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                    icon: const Icon(Icons.verified_rounded),
                    label: const Text('Confirm Deliverable & Advance to Perfect (Audit)'),
                    onPressed: () async {
                      await ref.read(taskRepositoryProvider).advanceToPerfect(t.id);
                      _tabController?.animateTo(4);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Advanced to Audit stage!')));
                      }
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 3. CONCENTRATE PERFORM STAGE (Standard Focus Timer Cockpit)
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildHeader('Stage 4: Perform', isActive ? 'Active execution focus block.' : 'Completed Focus Session (Read-Only)'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
          child: Column(
            children: [
              Text(_formatTimerSeconds(_remainingSeconds), style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 2)),
              const SizedBox(height: 16),
              if (isActive)
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: _isTimerRunning ? Colors.amber.shade800 : Colors.indigoAccent, foregroundColor: Colors.white),
                  icon: Icon(_isTimerRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(_isTimerRunning ? 'Pause Block' : 'Start Focus'),
                  onPressed: _toggleTimer,
                ),
            ],
          ),
        ),
        if (isActive) ...[
          const SizedBox(height: 24),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.indigoAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
            icon: const Icon(Icons.flag_rounded),
            label: const Text('Complete Focus Block & Proceed to Perfect'),
            onPressed: () async {
              _timer?.cancel();
              await ref.read(taskRepositoryProvider).advanceToPerfect(t.id);
              _tabController?.animateTo(4);
            },
          ),
        ]
      ],
    );
  }

  // --- STAGE 5: PERFECT (Restored Complete QC Gate, 5 Whys RCA, & Retrospective) ---
  // --- STAGE 5: PERFECT (Tailored for Automate, Delegate, & Concentrate) ---
  Widget _buildPerfectStage(HydratedTask ht, bool isActive, Color surface, Color card, Color border, bool isDark) {
    final t = ht.task;
    final isDone = t.currentStage == StageEnum.finished;

    // 1. AUTOMATE PERFECT STAGE: Monitor & Reliability Sign-Off
    // AUTOMATE PERFECT STAGE: Production Health & Uptime Verification
    if (t.priorityCategory == PriorityEnum.automate) {
      final uncompletedMandatory = ht.checklist.where((i) => i.isMandatory && !_completedChecklistIds.contains(i.id)).length;
      final canArchive = uncompletedMandatory == 0;

      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 5: Perfect - Production Health & Uptime', isActive ? 'Verify monitoring alerts, error backoffs, and schedule reliability.' : 'Completed Monitor Archive (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Production Health & Uptime Verification Checklist:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                ...ht.checklist.map((item) {
                  final isChecked = _completedChecklistIds.contains(item.id);
                  return CheckboxListTile(
                    dense: true,
                    value: isChecked,
                    title: Text(item.title, style: TextStyle(fontWeight: item.isMandatory ? FontWeight.bold : FontWeight.normal)),
                    subtitle: Text(item.isMandatory ? 'Mandatory Health Gate' : 'Optional Monitor'),
                    onChanged: isActive ? (bool? val) async {
                      if (val == null) return;
                      setState(() {
                        if (val) {
                          _completedChecklistIds.add(item.id);
                        } else {
                          _completedChecklistIds.remove(item.id);
                        }
                      });
                      await ref.read(taskRepositoryProvider).toggleChecklistItem(item.id, !val);
                    } : null,
                  );
                }),
                const SizedBox(height: 16),
                TextField(
                  controller: _goodController,
                  maxLines: 2,
                  readOnly: !isActive,
                  decoration: const InputDecoration(labelText: 'Reliability Debrief & Maintenance Notes', border: OutlineInputBorder()),
                ),
                if (isActive) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: canArchive ? Colors.green : Colors.grey,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    icon: Icon(canArchive ? Icons.verified_rounded : Icons.lock_rounded),
                    label: Text(canArchive ? 'Final Sign-Off & Archive Automation Task' : 'Locked ($uncompletedMandatory Mandatory Health Gates Left)'),
                    onPressed: canArchive ? () async {
                      await ref.read(taskRepositoryProvider).completePerfect(t.id, true, _goodController.text.trim());
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Automation task successfully verified and archived!')));
                    } : null,
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 2. DELEGATE PERFECT STAGE: Audit & Final Settlement
    if (t.priorityCategory == PriorityEnum.delegate) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildHeader('Stage 5: Perfect - Audit & Settlement', isActive ? 'Audit deliverable against specs, record performance rating, and close out.' : 'Finished Delegation Archive (Read-Only)'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('1. Deliverable vs. Spec Audit Grid', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                _buildRow('Agreed Deliverable Spec', t.delegateDeliverableSpecs?.isEmpty ?? true ? 'None specified' : t.delegateDeliverableSpecs!, isDark),
                const Divider(height: 16),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _delegateSpecMet,
                  title: const Text('Does the final output meet all defined specifications?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                  onChanged: isActive ? (v) => setState(() => _delegateSpecMet = v ?? true) : null,
                ),
                const Divider(height: 24),
                const Text('2. Performance Rating & Feedback Log', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Assignee / Vendor Rating:', style: TextStyle(fontSize: 12)),
                    Row(
                      children: List.generate(5, (index) {
                        return IconButton(
                          visualDensity: VisualDensity.compact,
                          icon: Icon(
                            index < _delegatePerformanceRating ? Icons.star_rounded : Icons.star_outline_rounded,
                            color: Colors.amber,
                            size: 20,
                          ),
                          onPressed: isActive ? () => setState(() => _delegatePerformanceRating = index + 1) : null,
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _delegateAuditNotesController,
                  maxLines: 2,
                  readOnly: !isActive,
                  decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Record feedback on speed, communication, and output quality...'),
                ),
                if (isActive) ...[
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade800, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48)),
                    icon: const Icon(Icons.done_all_rounded),
                    label: const Text('Final Closure & Archive Delegation'),
                    onPressed: () async {
                      final debrief = StringBuffer()
                        ..writeln('[DELEGATE AUDIT SETTLEMENT]')
                        ..writeln('  Spec Met: ${_delegateSpecMet ? "Yes" : "No"}')
                        ..writeln('  Performance Rating: $_delegatePerformanceRating / 5 stars')
                        ..writeln('  Feedback: ${_delegateAuditNotesController.text.trim().isEmpty ? "None specified" : _delegateAuditNotesController.text.trim()}');
                      await ref.read(taskRepositoryProvider).completePerfect(t.id, _delegateSpecMet, debrief.toString().trim());
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delegation audited and successfully archived!'), backgroundColor: Colors.orange));
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      );
    }

    // 3. CONCENTRATE PERFECT STAGE (Standard QC Gate & Process Retrospective)
    String good = 'None recorded';
    String lacks = 'None recorded';
    String improve = 'None recorded';
    if (t.debriefNote != null && t.debriefNote!.contains('[QC PASSED REVIEW]')) {
      final lines = t.debriefNote!.split('\n');
      for (final line in lines) {
        if (line.contains('What was good:')) {
          good = line.replaceFirst(RegExp(r'.*What was good:\s*'), '').trim();
        } else if (line.contains('What lacked:')) {
          lacks = line.replaceFirst(RegExp(r'.*What lacked:\s*'), '').trim();
        } else if (line.contains('What can improve:')) {
          improve = line.replaceFirst(RegExp(r'.*What can improve:\s*'), '').trim();
        }
      }
    }
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildHeader(
          'Stage 5: Perfect (QA & Continuous Improvement)',
          isActive
              ? 'Evaluate Quality Control gate, log debrief or conduct Root Cause Analysis.'
              : 'Finished Task Archive (Read-Only)',
        ),
        const SizedBox(height: 16),
        if (!isActive) ...[
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow('Lifecycle Status', isDone ? 'FINISHED & ARCHIVED' : (t.isBlocked ? 'BLOCKED' : 'IN PROGRESS'), isDark, highlight: true),
                const Divider(height: 24),
                const Row(
                  children: [
                    Icon(Icons.check_circle_rounded, color: Colors.green, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'QC Passed: Process Retrospective',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildFeedbackCard(title: '1. What was good about the process', content: good, cardColor: card, border: border, isDark: isDark, accentColor: Colors.green),
                const SizedBox(height: 10),
                _buildFeedbackCard(title: '2. What lacked in the process', content: lacks, cardColor: card, border: border, isDark: isDark, accentColor: Colors.orangeAccent),
                const SizedBox(height: 10),
                _buildFeedbackCard(title: '3. What can we improve next time', content: improve, cardColor: card, border: border, isDark: isDark, accentColor: Colors.indigoAccent),
              ],
            ),
          ),
        ] else ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Quality Control Decision:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 12),
                RadioListTile<String>(
                  value: 'passed',
                  groupValue: _qcDecision,
                  activeColor: Colors.green,
                  title: const Text('QC Passed', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  subtitle: const Text('Deliverable meets quality standards. Proceed to log retrospective debrief.'),
                  onChanged: (val) => setState(() => _qcDecision = val),
                ),
                RadioListTile<String>(
                  value: 'failed',
                  groupValue: _qcDecision,
                  activeColor: Colors.redAccent,
                  title: const Text('QC Failed', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
                  subtitle: const Text('Deliverable had defects or blockages. Proceed to 5 Whys Root Cause Analysis.'),
                  onChanged: (val) => setState(() => _qcDecision = val),
                ),
              ],
            ),
          ),
          if (_qcDecision == 'passed') ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.green.withOpacity(0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Text('Review & Process Feedback', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(controller: _goodController, maxLines: 2, decoration: const InputDecoration(labelText: '1. What was good about the process?', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(controller: _lacksController, maxLines: 2, decoration: const InputDecoration(labelText: '2. What lacked in the process?', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(controller: _improveController, maxLines: 2, decoration: const InputDecoration(labelText: '3. What can we improve next time?', border: OutlineInputBorder())),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    icon: _isSubmitting ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.done_all_rounded),
                    label: Text(_isSubmitting ? 'Submitting Review...' : 'Submit Review & Finish Task'),
                    onPressed: _isSubmitting ? null : () => _handleQcPassed(t.id),
                  ),
                ],
              ),
            ),
          ],
          if (_qcDecision == 'failed') ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.redAccent.withOpacity(0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.psychology_alt_rounded, color: Colors.redAccent, size: 22),
                      SizedBox(width: 8),
                      Text('5 Whys Root Cause Analysis (RCA)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(controller: _rcaReasonController, decoration: const InputDecoration(labelText: 'Trigger Problem: What failed during QC?', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  ...List.generate(5, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TextField(controller: _whyControllers[index], decoration: InputDecoration(labelText: 'Why #${index + 1}?', border: const OutlineInputBorder(), isDense: true)),
                    );
                  }),
                  const SizedBox(height: 4),
                  DropdownButtonFormField<RootCauseEnum>(
                    value: _selectedRootCause,
                    decoration: const InputDecoration(labelText: 'Root Cause Category', border: OutlineInputBorder(), isDense: true),
                    items: RootCauseEnum.values.map((cause) => DropdownMenuItem(value: cause, child: Text(cause.name.toUpperCase()))).toList(),
                    onChanged: (v) => setState(() => _selectedRootCause = v ?? RootCauseEnum.process),
                  ),
                  const SizedBox(height: 12),
                  TextField(controller: _countermeasureController, decoration: const InputDecoration(labelText: 'Countermeasure: What needs to be done to proceed?', helperText: 'Action converted into a new High Priority task.', border: OutlineInputBorder())),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    icon: _isSubmitting ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Icon(Icons.auto_fix_high_rounded),
                    label: Text(_isSubmitting ? 'Processing 5 Whys...' : 'Complete 5 Whys & Spawn Urgent Remedial Task'),
                    onPressed: _isSubmitting ? null : () => _handleQcFailed(ht),
                  ),
                ],
              ),
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildFeedbackCard({required String title, required String content, required Color cardColor, required Color border, required bool isDark, required Color accentColor}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 6, height: 6, decoration: BoxDecoration(color: accentColor, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87)),
            ],
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Text(content, style: TextStyle(fontSize: 13, color: isDark ? Colors.white : Colors.black87)),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildRow(String label, String value, bool isDark, {bool highlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: isDark ? Colors.white60 : Colors.black54, fontSize: 13)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: highlight ? Colors.indigoAccent : (isDark ? Colors.white : Colors.black87))),
      ],
    );
  }
}