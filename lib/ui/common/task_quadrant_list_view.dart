import 'package:flutter/material.dart';
import '../../models/hydrated_task.dart';
import 'empty_state.dart';
import 'task_card_wrapper.dart';

class TaskQuadrantListView extends StatelessWidget {
  final List<HydratedTask> tasks;
  final Color badgeColor;
  final String Function(HydratedTask)? actionLabelBuilder;
  final IconData actionIcon;
  final void Function(HydratedTask)? onAction;
  final IconData emptyIcon;
  final String emptyTitle;
  final String emptySubtitle;

  const TaskQuadrantListView({
    super.key,
    required this.tasks,
    required this.badgeColor,
    this.actionLabelBuilder,
    this.actionIcon = Icons.arrow_forward,
    this.onAction,
    required this.emptyIcon,
    required this.emptyTitle,
    required this.emptySubtitle,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return EmptyState(
        icon: emptyIcon,
        title: emptyTitle,
        subtitle: emptySubtitle,
      );
    }

    // Default sorting: Importance -> Urgency -> Latest
    final sortedTasks = List<HydratedTask>.from(tasks);
    sortedTasks.sort((a, b) {
      // 1. Importance (Descending: 2 -> 1 -> 0)
      int cmp = b.task.importanceScore.compareTo(a.task.importanceScore);
      if (cmp != 0) return cmp;

      // 2. Urgency (Descending: 2 -> 1 -> 0)
      cmp = b.task.urgencyScore.compareTo(a.task.urgencyScore);
      if (cmp != 0) return cmp;

      // 3. Latest creation date (Descending)
      return b.task.createdAt.compareTo(a.task.createdAt);
    });

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          itemCount: sortedTasks.length,
          separatorBuilder: (_, __) => Divider(
            height: 1,
            thickness: 0.5,
            color: isDark ? Colors.white10 : Colors.grey.shade200,
          ),
          itemBuilder: (context, i) {
            final t = sortedTasks[i];
            return TaskCardWrapper(
              task: t,
              badgeColor: badgeColor,
              actionLabel: actionLabelBuilder != null
                  ? actionLabelBuilder!(t)
                  : 'Execute',
              actionIcon: actionIcon,
              onAction: () => onAction?.call(t),
            );
          },
        ),
      ),
    );
  }
}