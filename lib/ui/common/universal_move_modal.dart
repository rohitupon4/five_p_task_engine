import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/app_database.dart';
import '../../models/hydrated_task.dart';
import '../../state/task_repository.dart';

class UniversalMoveModal extends ConsumerWidget {
  final HydratedTask task;
  const UniversalMoveModal({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = task.task;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF161B2E) : Colors.white;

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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Move / Re-Triage Task',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            Text(
              'Task: ${t.title}',
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.grey[700],
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Current Group: ${t.priorityCategory.name.toUpperCase()}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.indigoAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Select destination priority group:',
              style: TextStyle(
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            _MoveOption(
              icon: Icons.flash_on,
              color: Colors.redAccent,
              title: 'Concentrate (Execute via 5P)',
              subtitle: 'Unlocks sequential Plan -> Prepare -> Perform -> Perfect workflow.',
              isCurrent: t.priorityCategory == PriorityEnum.concentrate,
              onTap: () async {
                await ref.read(taskRepositoryProvider).moveTaskPriority(t.id, PriorityEnum.concentrate);
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _MoveOption(
              icon: Icons.hourglass_empty,
              color: Colors.blueGrey,
              title: 'Procrastinate (Incubate & Defer)',
              subtitle: 'Park task until ready to triage or execute.',
              isCurrent: t.priorityCategory == PriorityEnum.procrastinate,
              onTap: () async {
                await ref.read(taskRepositoryProvider).moveTaskPriority(t.id, PriorityEnum.procrastinate);
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _MoveOption(
              icon: Icons.smart_toy_outlined,
              color: Colors.teal,
              title: 'Automate (AI & Scripts)',
              subtitle: 'Route to AI workbench to craft scripts or webhook triggers.',
              isCurrent: t.priorityCategory == PriorityEnum.automate,
              onTap: () async {
                await ref.read(taskRepositoryProvider).moveTaskPriority(t.id, PriorityEnum.automate);
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _MoveOption(
              icon: Icons.handshake_outlined,
              color: Colors.orangeAccent,
              title: 'Delegate (Assign Out)',
              subtitle: 'Assign to internal teammates or external contractors.',
              isCurrent: t.priorityCategory == PriorityEnum.delegate,
              onTap: () async {
                await ref.read(taskRepositoryProvider).moveTaskPriority(t.id, PriorityEnum.delegate);
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _MoveOption(
              icon: Icons.delete_outline,
              color: Colors.grey,
              title: 'Eliminate (Discard Task)',
              subtitle: 'Zero-leverage item. Discard and remove from active pipeline.',
              isCurrent: t.priorityCategory == PriorityEnum.eliminate,
              onTap: () async {
                await ref.read(taskRepositoryProvider).moveTaskPriority(t.id, PriorityEnum.eliminate);
                if (context.mounted) Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MoveOption extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final bool isCurrent;
  final VoidCallback onTap;

  const _MoveOption({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.isCurrent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isCurrent
        ? color.withOpacity(isDark ? 0.18 : 0.08)
        : (isDark ? const Color(0xFF1E2438) : Colors.white);
    final borderColor = isCurrent
        ? color.withOpacity(0.7)
        : (isDark ? Colors.white12 : Colors.grey.shade300);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: borderColor, width: isCurrent ? 1.5 : 1),
      ),
      color: cardBg,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            if (isCurrent) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'CURRENT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
        ),
        trailing: isCurrent
            ? null
            : Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: isDark ? Colors.white38 : Colors.grey,
              ),
        onTap: isCurrent ? null : onTap,
      ),
    );
  }
}