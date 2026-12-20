import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/app_database.dart';
import '../models/hydrated_task.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final notesStreamProvider = StreamProvider<List<NotesTableData>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.notesTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
});

// Optimized: Single batch queries resolving N+1 latency
final tasksStreamProvider = StreamProvider<List<HydratedTask>>((ref) {
  final db = ref.watch(databaseProvider);

  return db.select(db.tasksTable).watch().asyncMap((tasks) async {
    if (tasks.isEmpty) return <HydratedTask>[];
    final taskIds = tasks.map((t) => t.id).toList();

    // 1. Batch query for all subtasks
    final allSubtasks = await (db.select(db.taskSubtasksTable)
          ..where((tbl) => tbl.taskId.isIn(taskIds)))
        .get();

    // 2. Batch query for all checklists
    final allChecklists = await (db.select(db.taskChecklistsTable)
          ..where((tbl) => tbl.taskId.isIn(taskIds)))
        .get();

    // 3. Batch query for all latest RCAs
    final allRcas = await (db.select(db.fiveWhysRecordsTable)
          ..where((tbl) => tbl.taskId.isIn(taskIds))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();

    // Map into fast in-memory lookup tables
    final subtasksMap = <String, List<TaskSubtasksTableData>>{};
    for (final st in allSubtasks) {
      subtasksMap.putIfAbsent(st.taskId, () => []).add(st);
    }

    final checklistsMap = <String, List<TaskChecklistsTableData>>{};
    for (final cl in allChecklists) {
      checklistsMap.putIfAbsent(cl.taskId, () => []).add(cl);
    }

    final rcaMap = <String, FiveWhysRecordsTableData>{};
    for (final rca in allRcas) {
      rcaMap.putIfAbsent(rca.taskId, () => rca);
    }

    // Stitch together in memory with O(1) performance
    return tasks.map((task) {
      return HydratedTask(
        task: task,
        subtasks: subtasksMap[task.id] ?? const [],
        checklist: checklistsMap[task.id] ?? const [],
        rca: rcaMap[task.id],
      );
    }).toList();
  });
});