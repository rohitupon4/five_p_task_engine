import 'package:drift/drift.dart';
import 'package:five_p_task_engine/models/hydrated_task.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../database/app_database.dart';
import 'database_provider.dart';

final taskRepositoryProvider = Provider((ref) {
  final db = ref.watch(databaseProvider);
  return TaskRepository(db);
});

class TaskRepository {
  final AppDatabase _db;
  TaskRepository(this._db);

  PriorityEnum calculatePriority(int importance, int urgency) {
    if (importance == 2 && urgency == 2) return PriorityEnum.concentrate;
    if (importance == 2 && urgency == 1) return PriorityEnum.concentrate;
    if (importance == 1 && urgency == 2) return PriorityEnum.automate;
    if (importance == 2 && urgency == 0) return PriorityEnum.concentrate;
    if (importance == 1 && urgency == 1) return PriorityEnum.automate;
    if (importance == 0 && urgency == 2) return PriorityEnum.delegate;
    if (importance == 1 && urgency == 0) return PriorityEnum.procrastinate;
    if (importance == 0 && urgency == 1) return PriorityEnum.delegate;
    return PriorityEnum.eliminate;
  }

  Future<void> addTask({
    required String title,
    required String description,
    required int importance,
    required int urgency,
    int durationValue = 25,
    DurationUnit durationUnit = DurationUnit.minutes,
  }) async {
    final priority = calculatePriority(importance, urgency);
    final initialStage = (priority == PriorityEnum.eliminate)
        ? StageEnum.eliminated
        : (priority == PriorityEnum.concentrate ? StageEnum.plan : StageEnum.prioritize);
    final taskId = const Uuid().v4();

    // Define category-specific default checklist items
    final defaultChecklist = priority == PriorityEnum.automate
        ? [
            ('API keys & webhook endpoints verified', true),
            ('Environment variables and secrets injected', true),
            ('Dry-run test environment reachable', false),
          ]
        : priority == PriorityEnum.delegate
            ? [
                ('Deliverable specifications and format confirmed', true),
                ('Handoff channel and recipient assigned', true),
                ('Review deadline and reference notes linked', false),
              ]
            : [
                ('Tools & software verified', true),
                ('Input credentials & keys present', true),
                ('Dedicated execution block reserved', false),
              ];

    await _db.transaction(() async {
      await _db.into(_db.tasksTable).insert(
            TasksTableCompanion.insert(
              id: taskId,
              title: title,
              description: Value(description),
              importanceScore: importance,
              urgencyScore: urgency,
              priorityCategory: priority,
              currentStage: Value(initialStage),
              durationValue: Value(durationValue),
              durationUnit: Value(durationUnit),
            ),
          );

      for (final item in defaultChecklist) {
        await _db.into(_db.taskChecklistsTable).insert(
              TaskChecklistsTableCompanion.insert(
                id: const Uuid().v4(),
                taskId: taskId,
                title: item.$1,
                isMandatory: Value(item.$2),
              ),
            );
      }
    });
  }

  Future<void> moveTaskPriority(String taskId, PriorityEnum newPriority) async {
    final targetStage = newPriority == PriorityEnum.concentrate
        ? StageEnum.plan
        : (newPriority == PriorityEnum.eliminate ? StageEnum.eliminated : StageEnum.prioritize);
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        priorityCategory: Value(newPriority),
        currentStage: Value(targetStage),
        isBlocked: const Value(false),
      ),
    );
  }

  Future<void> updatePlan(
    String taskId,
    int durationValue,
    DurationUnit durationUnit,
    List<({String id, String title, int durationValue, DurationUnit durationUnit})> subtasks, {
    DateTime? scheduledAt,
  }) async {
    await _db.transaction(() async {
      await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
        TasksTableCompanion(
          currentStage: const Value(StageEnum.prepare),
          durationValue: Value(durationValue),
          durationUnit: Value(durationUnit),
          scheduledAt: Value(scheduledAt),
        ),
      );
      await (_db.delete(_db.taskSubtasksTable)..where((t) => t.taskId.equals(taskId))).go();
      for (final st in subtasks) {
        await _db.into(_db.taskSubtasksTable).insert(
              TaskSubtasksTableCompanion.insert(
                id: st.id,
                taskId: taskId,
                title: st.title,
                durationValue: Value(st.durationValue),
                durationUnit: Value(st.durationUnit),
              ),
            );
      }
    });
  }

  // Instant subtask addition with explicit user-entered duration
  Future<void> addSubtaskInstant({
    required String taskId,
    required String id,
    required String title,
    required int durationValue,
    DurationUnit durationUnit = DurationUnit.minutes,
  }) async {
    await _db.into(_db.taskSubtasksTable).insert(
          TaskSubtasksTableCompanion.insert(
            id: id,
            taskId: taskId,
            title: title,
            durationValue: Value(durationValue),
            durationUnit: Value(durationUnit),
          ),
        );
  }

  Future<void> deleteSubtaskInstant(String subtaskId) async {
    await (_db.delete(_db.taskSubtasksTable)..where((s) => s.id.equals(subtaskId))).go();
  }

  Future<void> updateTaskTitleAndDescription({
    required String taskId,
    required String title,
    required String description,
  }) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
          TasksTableCompanion(
            title: Value(title),
            description: Value(description),
          ),
        );
  }

  Future<void> toggleChecklistItem(String itemId, bool currentVal) async {
    await (_db.update(_db.taskChecklistsTable)..where((c) => c.id.equals(itemId))).write(
      TaskChecklistsTableCompanion(isCompleted: Value(!currentVal)),
    );
  }

  Future<TaskChecklistsTableData> addChecklistItem(String taskId, String title, bool isMandatory) async {
    return await _db.into(_db.taskChecklistsTable).insertReturning(
          TaskChecklistsTableCompanion.insert(
            id: const Uuid().v4(),
            taskId: taskId,
            title: title,
            isMandatory: Value(isMandatory),
          ),
        );
  }

  Future<void> advanceToPerform(String taskId) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      const TasksTableCompanion(currentStage: Value(StageEnum.perform)),
    );
  }

  Future<void> toggleSubtask(String subtaskId, bool currentVal) async {
    await (_db.update(_db.taskSubtasksTable)..where((s) => s.id.equals(subtaskId))).write(
      TaskSubtasksTableCompanion(isDone: Value(!currentVal)),
    );
  }

  Future<void> advanceToPerfect(String taskId) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      const TasksTableCompanion(
        currentStage: Value(StageEnum.perfect),
        isBlocked: Value(false),
      ),
    );
  }

  Future<void> completePerfect(String taskId, bool passedQa, String debrief) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        currentStage: Value(passedQa ? StageEnum.finished : StageEnum.plan),
        isBlocked: Value(!passedQa),
        debriefNote: Value(debrief),
      ),
    );
  }

  Future<void> saveAiBlueprint(String taskId, String blueprint) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(aiAutomationBlueprint: Value(blueprint)),
    );
  }

  Future<void> recordDelegation({
    required String taskId,
    required DelegationType type,
    required String assignee,
    required String notes,
  }) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        delegationType: Value(type),
        delegationAssignee: Value(assignee),
        delegationNotes: Value(notes),
        delegatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> confirmDelegationFeedback({
    required String taskId,
    required bool isComplete,
    required String feedback,
  }) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        isDelegationComplete: Value(isComplete),
        delegationFeedback: Value(feedback),
        currentStage: Value(isComplete ? StageEnum.finished : StageEnum.prioritize),
        isBlocked: Value(!isComplete),
      ),
    );
  }

  Future<void> logFiveWhys({
    required String taskId,
    required String reason,
    required List<String> whys,
    required RootCauseEnum cause,
    required String countermeasure,
  }) async {
    await _db.transaction(() async {
      await _db.into(_db.fiveWhysRecordsTable).insert(
            FiveWhysRecordsTableCompanion.insert(
              id: const Uuid().v4(),
              taskId: taskId,
              triggerReason: reason,
              why1: whys[0],
              why2: whys[1],
              why3: whys[2],
              why4: whys[3],
              why5: whys[4],
              rootCauseCategory: cause,
              countermeasure: countermeasure,
            ),
          );
      await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
        const TasksTableCompanion(isBlocked: Value(true)),
      );
    });
  }

  Future<NotesTableData> addNote({
    String? id,
    required String title,
    required NoteType type,
    required String payload,
    String? extraMetadata,
  }) async {
    final noteId = id ?? const Uuid().v4();
    final companion = NotesTableCompanion.insert(
      id: noteId,
      title: title,
      type: type,
      payload: payload,
      extraMetadata: Value(extraMetadata),
      createdAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    );
    return await _db.into(_db.notesTable).insertReturning(companion);
  }

  Future<void> deleteNote(String noteId) async {
    await (_db.delete(_db.notesTable)..where((t) => t.id.equals(noteId))).go();
  }

  Future<void> linkNoteToTask(String noteId, String taskId) async {
    await _db.into(_db.taskNotesTable).insertOnConflictUpdate(
          TaskNotesTableCompanion.insert(
            taskId: taskId,
            noteId: noteId,
          ),
        );
  }

  Future<List<NotesTableData>> getNotesForTask(String taskId) async {
    final query = _db.select(_db.taskNotesTable).join([
      innerJoin(_db.notesTable, _db.notesTable.id.equalsExp(_db.taskNotesTable.noteId)),
    ])..where(_db.taskNotesTable.taskId.equals(taskId));
    final rows = await query.get();
    return rows.map((row) => row.readTable(_db.notesTable)).toList();
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String payload,
    String? extraMetadata,
  }) async {
    await (_db.update(_db.notesTable)..where((t) => t.id.equals(id))).write(
          NotesTableCompanion(
            title: Value(title),
            payload: Value(payload),
            extraMetadata: Value(extraMetadata),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<void> deleteTask(String taskId) async {
    await _db.transaction(() async {
      await (_db.delete(_db.taskChecklistsTable)..where((c) => c.taskId.equals(taskId))).go();
      await (_db.delete(_db.taskSubtasksTable)..where((s) => s.taskId.equals(taskId))).go();
      await (_db.delete(_db.taskNotesTable)..where((tn) => tn.taskId.equals(taskId))).go();
      await (_db.delete(_db.fiveWhysRecordsTable)..where((w) => w.taskId.equals(taskId))).go();
      await (_db.delete(_db.tasksTable)..where((t) => t.id.equals(taskId))).go();
    });
  }

  Stream<HydratedTask?> watchTaskById(String taskId) {
    final taskQuery = _db.select(_db.tasksTable)..where((t) => t.id.equals(taskId));
    final checklistQuery = _db.select(_db.taskChecklistsTable)..where((c) => c.taskId.equals(taskId));
    final subtasksQuery = _db.select(_db.taskSubtasksTable)..where((s) => s.taskId.equals(taskId));
    return taskQuery.watchSingleOrNull().asyncMap((task) async {
      if (task == null) return null;
      final checklists = await checklistQuery.get();
      final subtasks = await subtasksQuery.get();
      return HydratedTask(
        task: task,
        checklist: checklists,
        subtasks: subtasks,
      );
    });
  }

  Future<void> deleteChecklistItem(String itemId) async {
    await (_db.delete(_db.taskChecklistsTable)..where((c) => c.id.equals(itemId))).go();
  }

  // Update task details and re-evaluate Eisenhower priority matrix
  Future<void> updateTask({
    required String taskId,
    required String title,
    required String description,
    required int importance,
    required int urgency,
  }) async {
    final priority = calculatePriority(importance, urgency);
    final targetStage = (priority == PriorityEnum.eliminate)
        ? StageEnum.eliminated
        : (priority == PriorityEnum.concentrate ? StageEnum.plan : StageEnum.prioritize);
    
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
          TasksTableCompanion(
            title: Value(title),
            description: Value(description),
            importanceScore: Value(importance),
            urgencyScore: Value(urgency),
            priorityCategory: Value(priority),
            currentStage: Value(targetStage),
          ),
        );
  }

  // Attach note content as a Subtask to a target task
  Future<void> attachNoteAsSubtask({
    required String noteTitle,
    required String notePayload,
    required String taskId,
  }) async {
    await _db.into(_db.taskSubtasksTable).insert(
          TaskSubtasksTableCompanion.insert(
            id: const Uuid().v4(),
            taskId: taskId,
            title: 'Note: $noteTitle',
            durationValue: const Value(15),
            durationUnit: const Value(DurationUnit.minutes),
          ),
        );
  }

  // Attach note content as a Prerequisite or Mandatory Prerequisite
  Future<void> attachNoteAsPrerequisite({
    required String noteTitle,
    required String taskId,
    required bool isMandatory,
  }) async {
    await _db.into(_db.taskChecklistsTable).insert(
          TaskChecklistsTableCompanion.insert(
            id: const Uuid().v4(),
            taskId: taskId,
            title: 'Ref: $noteTitle',
            isMandatory: Value(isMandatory),
          ),
        );
  }

  Future<void> updateAutomateAudit({
    required String taskId,
    required String triggerType,
    required String inputSchema,
    required String triggerConditions,
    required String executionEnvironment,
  }) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        autoTriggerType: Value(triggerType),
        autoInputSchema: Value(inputSchema),
        autoTriggerConditions: Value(triggerConditions),
        autoExecutionEnvironment: Value(executionEnvironment),
        currentStage: const Value(StageEnum.prepare),
      ),
    );
  }

  Future<void> updateDelegateSpecs({
    required String taskId,
    required DelegationType type,
    required String specs,
    required String linkedNotes,
    required bool includeAttachedNotes,
    DateTime? reviewDeadline,
  }) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(
        delegationType: Value(type),
        delegateDeliverableSpecs: Value(specs),
        delegateLinkedNotes: Value(linkedNotes),
        includeAttachedNotes: Value(includeAttachedNotes),
        delegateReviewDeadline: Value(reviewDeadline),
        currentStage: const Value(StageEnum.prepare),
      ),
    );
  }
  
  Future<void> advanceStage(String taskId, StageEnum nextStage) async {
    await (_db.update(_db.tasksTable)..where((t) => t.id.equals(taskId))).write(
      TasksTableCompanion(currentStage: Value(nextStage)),
    );
  }

}