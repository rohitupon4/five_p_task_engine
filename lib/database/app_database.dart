import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

enum PriorityEnum { concentrate, procrastinate, automate, delegate, eliminate }
enum StageEnum { prioritize, plan, prepare, perform, perfect, finished, eliminated }
enum DurationUnit { minutes, hours, days }
enum RootCauseEnum { process, tooling, skill, externalFactors, scope, people, technology, environment, management, none }
enum DelegationType { internalTeam, externalVendor }
enum NoteType { text, paint, audio, image }

class NotesTable extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  TextColumn get type => textEnum<NoteType>()();
  TextColumn get payload => text()();
  TextColumn get extraMetadata => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

class TaskNotesTable extends Table {
  TextColumn get taskId => text().customConstraint(
        'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
      )();
  TextColumn get noteId => text().customConstraint(
        'NOT NULL REFERENCES notes_table(id) ON DELETE CASCADE',
      )();

  @override
  Set<Column> get primaryKey => {taskId, noteId};
}

class TasksTable extends Table {
  TextColumn get id => text()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  TextColumn get description => text().withDefault(const Constant(''))();
  IntColumn get importanceScore => integer()();
  IntColumn get urgencyScore => integer()();
  TextColumn get priorityCategory => textEnum<PriorityEnum>()();
  TextColumn get currentStage =>
      textEnum<StageEnum>().withDefault(Constant(StageEnum.prioritize.name))();
  IntColumn get durationValue => integer().withDefault(const Constant(25))();
  TextColumn get durationUnit =>
      textEnum<DurationUnit>().withDefault(Constant(DurationUnit.minutes.name))();
  BoolColumn get isBlocked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get scheduledAt => dateTime().nullable()();

  // --- AUTOMATE PIPELINE COLUMNS ---
  TextColumn get autoTriggerType => text().nullable()();
  TextColumn get autoInputSchema => text().nullable()();
  TextColumn get autoTriggerConditions => text().nullable()();
  TextColumn get autoExecutionEnvironment => text().nullable()();
  TextColumn get autoSandboxLogs => text().nullable()(); // Added for live console log persistence

  // --- DELEGATE PIPELINE COLUMNS ---
  TextColumn get delegateDeliverableSpecs => text().nullable()();
  TextColumn get delegationType => textEnum<DelegationType>().nullable()();
  TextColumn get delegationAssignee => text().nullable()();
  TextColumn get delegationNotes => text().nullable()();
  DateTimeColumn get delegatedAt => dateTime().nullable()();
  BoolColumn get isDelegationComplete => boolean().withDefault(const Constant(false))();
  TextColumn get delegationFeedback => text().nullable()();
  TextColumn get delegateLinkedNotes => text().nullable()();
  BoolColumn get includeAttachedNotes => boolean().withDefault(const Constant(false))();
  DateTimeColumn get delegateReviewDeadline => dateTime().nullable()();
  TextColumn get delegationEscalationLog => text().nullable()(); // Added for blocker follow-up logs

  // --- COMMON / PERFECT / RCA COLUMNS ---
  TextColumn get debriefNote => text().nullable()();
  TextColumn get aiAutomationBlueprint => text().nullable()();
  TextColumn get qcStatus => text().nullable()();
  TextColumn get qcGoodNotes => text().nullable()();
  TextColumn get qcLacksNotes => text().nullable()();
  TextColumn get qcImproveNotes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TaskSubtasksTable extends Table {
  TextColumn get id => text()();
  TextColumn get taskId => text().customConstraint(
        'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
      )();
  TextColumn get title => text()();
  IntColumn get durationValue => integer().withDefault(const Constant(15))();
  TextColumn get durationUnit =>
      textEnum<DurationUnit>().withDefault(Constant(DurationUnit.minutes.name))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class TaskChecklistsTable extends Table {
  TextColumn get id => text()();
  TextColumn get taskId => text().customConstraint(
        'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
      )();
  TextColumn get title => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isMandatory => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

class FiveWhysRecordsTable extends Table {
  TextColumn get id => text()();
  TextColumn get taskId => text().customConstraint(
        'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
      )();
  TextColumn get triggerReason => text()();
  TextColumn get why1 => text()();
  TextColumn get why2 => text()();
  TextColumn get why3 => text()();
  TextColumn get why4 => text()();
  TextColumn get why5 => text()();
  TextColumn get rootCauseCategory => textEnum<RootCauseEnum>()();
  TextColumn get countermeasure => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [
  TasksTable,
  TaskSubtasksTable,
  TaskChecklistsTable,
  FiveWhysRecordsTable,
  NotesTable,
  TaskNotesTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

@override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        await customStatement('PRAGMA foreign_keys = OFF;');
                 
        for (var target = from + 1; target <= to; target++) {
          switch (target) {
            case 2:
              break;
            case 3:
              await m.createTable(notesTable);
              await m.createTable(taskNotesTable);
              break;
            case 4:
            case 5:
              try { await m.addColumn(tasksTable, tasksTable.scheduledAt); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.qcStatus); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.qcGoodNotes); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.qcLacksNotes); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.qcImproveNotes); } catch (_) {}
              break;
            case 6:
              try { await m.addColumn(tasksTable, tasksTable.autoTriggerType); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.autoInputSchema); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegateDeliverableSpecs); } catch (_) {}
              break;
            case 7:
              try { await m.addColumn(tasksTable, tasksTable.autoTriggerConditions); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.autoExecutionEnvironment); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegateLinkedNotes); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegateReviewDeadline); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegationType); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegationAssignee); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegationNotes); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegatedAt); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.isDelegationComplete); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegationFeedback); } catch (_) {}
              break;
            case 8:
              try { await m.addColumn(tasksTable, tasksTable.includeAttachedNotes); } catch (_) {}
              break;
            case 9:
              try { await m.addColumn(tasksTable, tasksTable.autoSandboxLogs); } catch (_) {}
              try { await m.addColumn(tasksTable, tasksTable.delegationEscalationLog); } catch (_) {}
              break;
          }
        }

        await customStatement('PRAGMA foreign_keys = ON;');
      },
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON;');
        await customStatement('PRAGMA journal_mode = WAL;');
        await customStatement('PRAGMA synchronous = NORMAL;');

        // Comprehensive sanitization for existing device databases
        try {
          await customStatement("UPDATE tasks_table SET current_stage = 'plan' WHERE current_stage IS NULL OR current_stage = '';");
          await customStatement("UPDATE tasks_table SET priority_category = 'concentrate' WHERE priority_category IS NULL OR priority_category = '';");
          await customStatement("UPDATE tasks_table SET duration_unit = 'minutes' WHERE duration_unit IS NULL OR duration_unit = '';");
          await customStatement("UPDATE tasks_table SET duration_value = 25 WHERE duration_value IS NULL;");
          await customStatement("UPDATE tasks_table SET is_blocked = 0 WHERE is_blocked IS NULL;");
          await customStatement("UPDATE tasks_table SET include_attached_notes = 0 WHERE include_attached_notes IS NULL;");
          await customStatement("UPDATE tasks_table SET is_delegation_complete = 0 WHERE is_delegation_complete IS NULL;");
          
          await customStatement("UPDATE task_subtasks_table SET duration_value = 15 WHERE duration_value IS NULL;");
          await customStatement("UPDATE task_subtasks_table SET duration_unit = 'minutes' WHERE duration_unit IS NULL;");
          await customStatement("UPDATE task_subtasks_table SET is_done = 0 WHERE is_done IS NULL;");
          
          await customStatement("UPDATE task_checklists_table SET is_completed = 0 WHERE is_completed IS NULL;");
          await customStatement("UPDATE task_checklists_table SET is_mandatory = 1 WHERE is_mandatory IS NULL;");
        } catch (_) {}
      },
    );
  }

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'five_p_task_engine_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js')        
      ),
    );
  }
}