import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/database_provider.dart';
import '../common/task_quadrant_list_view.dart';
import '../modals/perfect_stage_modal.dart';
import '../modals/plan_stage_modal.dart';
import '../modals/prepare_stage_modal.dart';
import '../screens/perform_focus_screen.dart';
import '../screens/task_detail_screen.dart';

class TasksScreen extends ConsumerStatefulWidget {
  final VoidCallback onSwipeBackToNotes;

  const TasksScreen({super.key, required this.onSwipeBackToNotes});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _categoryTabController;
  
  // Category tab order: Concentrate (0), Procrastinate (1), Automate (2), Delegate (3), Eliminate (4), Finished (5)
  static const List<Color> _categoryColors = [
    Colors.redAccent,
    Colors.blueGrey,
    Colors.teal,
    Colors.orangeAccent,
    Colors.grey,
    Colors.green,
  ];

  @override
  void initState() {
    super.initState();
    _categoryTabController = TabController(length: 6, vsync: this);
    _categoryTabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _categoryTabController.dispose();
    super.dispose();
  }

  void _routeConcentrateStage(BuildContext context, HydratedTask task) {
    switch (task.task.currentStage) {
      case StageEnum.plan:
      case StageEnum.prioritize:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => PlanStageModal(task: task),
        );
        break;
      case StageEnum.prepare:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => PrepareStageModal(task: task),
        );
        break;
      case StageEnum.perform:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PerformFocusScreen(task: task)),
        );
        break;
      case StageEnum.perfect:
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => PerfectStageModal(task: task),
        );
        break;
      default:
        break;
    }
  }

  List<HydratedTask> _sortTasks(List<HydratedTask> tasks) {
    final sorted = List<HydratedTask>.from(tasks);
    sorted.sort((a, b) {
      int cmp = b.task.importanceScore.compareTo(a.task.importanceScore);
      if (cmp != 0) return cmp;
      cmp = b.task.urgencyScore.compareTo(a.task.urgencyScore);
      if (cmp != 0) return cmp;
      return b.task.createdAt.compareTo(a.task.createdAt);
    });
    return sorted;
  }

  Widget _buildCategoryTab(String label, Color color, int index) {
    final isSelected = _categoryTabController.index == index;
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? color : null,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(tasksStreamProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = _categoryColors[_categoryTabController.index];

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isDark ? Colors.white10 : Colors.grey.shade200,
                width: 1,
              ),
            ),
          ),
          child: TabBar(
            controller: _categoryTabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: activeColor,
            indicatorWeight: 2.5,
            labelPadding: const EdgeInsets.symmetric(horizontal: 16),
            labelStyle: const TextStyle(fontSize: 13),
            tabs: [
              _buildCategoryTab('Concentrate', Colors.redAccent, 0),
              _buildCategoryTab('Procrastinate', Colors.blueGrey, 1),
              _buildCategoryTab('Automate', Colors.teal, 2),
              _buildCategoryTab('Delegate', Colors.orangeAccent, 3),
              _buildCategoryTab('Eliminate', Colors.grey, 4),
              _buildCategoryTab('Finished', Colors.green, 5),
            ],
          ),
        ),
        Expanded(
          child: GestureDetector(
            // Detect rightward drag when on Concentrate tab (index 0) to return to Notes
            onHorizontalDragUpdate: (details) {
              if (_categoryTabController.index == 0 && details.delta.dx > 10) {
                widget.onSwipeBackToNotes();
              }
            },
            child: tasksAsync.when(
              loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              error: (err, _) => Center(child: Text('Failed to load tasks: $err')),
              data: (List<HydratedTask> allTasks) {
                return TabBarView(
                  controller: _categoryTabController,
                  children: [
                    // 1. Concentrate
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) =>
                              t.task.priorityCategory == PriorityEnum.concentrate &&
                              t.task.currentStage != StageEnum.finished &&
                              t.task.currentStage != StageEnum.eliminated)
                          .toList()),
                      badgeColor: Colors.redAccent,
                      actionIcon: Icons.play_arrow,
                      actionLabelBuilder: (t) =>
                          '5P Stage: ${t.task.currentStage.name.toUpperCase()}',
                      onAction: (t) => _routeConcentrateStage(context, t),
                      emptyIcon: Icons.flash_on,
                      emptyTitle: 'No Active Concentrate Tasks',
                      emptySubtitle:
                          'Tasks prioritized for immediate focus and 5P execution appear here.',
                    ),
                    // 2. Procrastinate (Now positioned before Automate)
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) =>
                              t.task.priorityCategory == PriorityEnum.procrastinate &&
                              t.task.currentStage != StageEnum.finished &&
                              t.task.currentStage != StageEnum.eliminated)
                          .toList()),
                      badgeColor: Colors.blueGrey,
                      actionIcon: Icons.pause_circle_outline,
                      actionLabelBuilder: (_) => 'Parked / Incubating',
                      onAction: (_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Use "Move" to assign this task to Concentrate, Automate, Delegate, or Eliminate.'),
                          ),
                        );
                      },
                      emptyIcon: Icons.hourglass_empty,
                      emptyTitle: 'Incubator Empty',
                      emptySubtitle:
                          'Low urgency/importance items parked here until ready for triage.',
                    ),
                    // 3. Automate
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) =>
                              t.task.priorityCategory == PriorityEnum.automate &&
                              t.task.currentStage != StageEnum.finished &&
                              t.task.currentStage != StageEnum.eliminated)
                          .toList()),
                      badgeColor: Colors.teal,
                      actionIcon: Icons.arrow_forward,
                      actionLabelBuilder: (t) => '4P Stage: ${t.task.currentStage.name.toUpperCase()}',
                      onAction: (t) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => TaskDetailScreen(taskId: t.task.id)),
                        );
                      },
                      emptyIcon: Icons.smart_toy_outlined,
                      emptyTitle: 'No Automation Targets',
                      emptySubtitle: 'Repetitive tasks mapped for script, webhook, or AI automation.',
                    ),
                    // 4. Delegate
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) =>
                              t.task.priorityCategory == PriorityEnum.delegate &&
                              t.task.currentStage != StageEnum.finished &&
                              t.task.currentStage != StageEnum.eliminated)
                          .toList()),
                      badgeColor: Colors.orangeAccent,
                      actionIcon: Icons.arrow_forward,
                      actionLabelBuilder: (t) => '4P Stage: ${t.task.currentStage.name.toUpperCase()}',
                      onAction: (t) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => TaskDetailScreen(taskId: t.task.id)),
                        );
                      },
                      emptyIcon: Icons.handshake_outlined,
                      emptyTitle: 'No Delegated Work',
                      emptySubtitle: 'Tasks assigned to internal teammates or external contractors.',
                    ),
                    // 5. Eliminate
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) =>
                              t.task.priorityCategory == PriorityEnum.eliminate ||
                              t.task.currentStage == StageEnum.eliminated)
                          .toList()),
                      badgeColor: Colors.grey,
                      actionIcon: Icons.delete_outline,
                      actionLabelBuilder: (_) => 'Eliminate',
                      emptyIcon: Icons.delete_sweep_outlined,
                      emptyTitle: 'No Eliminate Tasks',
                      emptySubtitle:
                          'Zero-leverage items discarded from your active pipeline appear here.',
                    ),
                    // 6. Finished
                    TaskQuadrantListView(
                      tasks: _sortTasks(allTasks
                          .where((t) => t.task.currentStage == StageEnum.finished)
                          .toList()),
                      badgeColor: Colors.green,
                      actionIcon: Icons.check_circle_outline,
                      actionLabelBuilder: (_) => 'Completed',
                      emptyIcon: Icons.done_all,
                      emptyTitle: 'No Completed Tasks',
                      emptySubtitle:
                          'Finished tasks archived here for auditing and RCA reflection.',
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}