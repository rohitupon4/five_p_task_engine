// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TasksTableTable extends TasksTable
    with TableInfo<$TasksTableTable, TasksTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _importanceScoreMeta = const VerificationMeta(
    'importanceScore',
  );
  @override
  late final GeneratedColumn<int> importanceScore = GeneratedColumn<int>(
    'importance_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urgencyScoreMeta = const VerificationMeta(
    'urgencyScore',
  );
  @override
  late final GeneratedColumn<int> urgencyScore = GeneratedColumn<int>(
    'urgency_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PriorityEnum, String>
  priorityCategory = GeneratedColumn<String>(
    'priority_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<PriorityEnum>($TasksTableTable.$converterpriorityCategory);
  @override
  late final GeneratedColumnWithTypeConverter<StageEnum, String> currentStage =
      GeneratedColumn<String>(
        'current_stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(StageEnum.prioritize.name),
      ).withConverter<StageEnum>($TasksTableTable.$convertercurrentStage);
  static const VerificationMeta _durationValueMeta = const VerificationMeta(
    'durationValue',
  );
  @override
  late final GeneratedColumn<int> durationValue = GeneratedColumn<int>(
    'duration_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(25),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DurationUnit, String>
  durationUnit = GeneratedColumn<String>(
    'duration_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(DurationUnit.minutes.name),
  ).withConverter<DurationUnit>($TasksTableTable.$converterdurationUnit);
  static const VerificationMeta _isBlockedMeta = const VerificationMeta(
    'isBlocked',
  );
  @override
  late final GeneratedColumn<bool> isBlocked = GeneratedColumn<bool>(
    'is_blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _scheduledAtMeta = const VerificationMeta(
    'scheduledAt',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
    'scheduled_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoTriggerTypeMeta = const VerificationMeta(
    'autoTriggerType',
  );
  @override
  late final GeneratedColumn<String> autoTriggerType = GeneratedColumn<String>(
    'auto_trigger_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoInputSchemaMeta = const VerificationMeta(
    'autoInputSchema',
  );
  @override
  late final GeneratedColumn<String> autoInputSchema = GeneratedColumn<String>(
    'auto_input_schema',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoTriggerConditionsMeta =
      const VerificationMeta('autoTriggerConditions');
  @override
  late final GeneratedColumn<String> autoTriggerConditions =
      GeneratedColumn<String>(
        'auto_trigger_conditions',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _autoExecutionEnvironmentMeta =
      const VerificationMeta('autoExecutionEnvironment');
  @override
  late final GeneratedColumn<String> autoExecutionEnvironment =
      GeneratedColumn<String>(
        'auto_execution_environment',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _autoSandboxLogsMeta = const VerificationMeta(
    'autoSandboxLogs',
  );
  @override
  late final GeneratedColumn<String> autoSandboxLogs = GeneratedColumn<String>(
    'auto_sandbox_logs',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _delegateDeliverableSpecsMeta =
      const VerificationMeta('delegateDeliverableSpecs');
  @override
  late final GeneratedColumn<String> delegateDeliverableSpecs =
      GeneratedColumn<String>(
        'delegate_deliverable_specs',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DelegationType?, String>
  delegationType = GeneratedColumn<String>(
    'delegation_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DelegationType?>($TasksTableTable.$converterdelegationTypen);
  static const VerificationMeta _delegationAssigneeMeta =
      const VerificationMeta('delegationAssignee');
  @override
  late final GeneratedColumn<String> delegationAssignee =
      GeneratedColumn<String>(
        'delegation_assignee',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _delegationNotesMeta = const VerificationMeta(
    'delegationNotes',
  );
  @override
  late final GeneratedColumn<String> delegationNotes = GeneratedColumn<String>(
    'delegation_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _delegatedAtMeta = const VerificationMeta(
    'delegatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> delegatedAt = GeneratedColumn<DateTime>(
    'delegated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDelegationCompleteMeta =
      const VerificationMeta('isDelegationComplete');
  @override
  late final GeneratedColumn<bool> isDelegationComplete = GeneratedColumn<bool>(
    'is_delegation_complete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_delegation_complete" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _delegationFeedbackMeta =
      const VerificationMeta('delegationFeedback');
  @override
  late final GeneratedColumn<String> delegationFeedback =
      GeneratedColumn<String>(
        'delegation_feedback',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _delegateLinkedNotesMeta =
      const VerificationMeta('delegateLinkedNotes');
  @override
  late final GeneratedColumn<String> delegateLinkedNotes =
      GeneratedColumn<String>(
        'delegate_linked_notes',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _includeAttachedNotesMeta =
      const VerificationMeta('includeAttachedNotes');
  @override
  late final GeneratedColumn<bool> includeAttachedNotes = GeneratedColumn<bool>(
    'include_attached_notes',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("include_attached_notes" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _delegateReviewDeadlineMeta =
      const VerificationMeta('delegateReviewDeadline');
  @override
  late final GeneratedColumn<DateTime> delegateReviewDeadline =
      GeneratedColumn<DateTime>(
        'delegate_review_deadline',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _delegationEscalationLogMeta =
      const VerificationMeta('delegationEscalationLog');
  @override
  late final GeneratedColumn<String> delegationEscalationLog =
      GeneratedColumn<String>(
        'delegation_escalation_log',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _debriefNoteMeta = const VerificationMeta(
    'debriefNote',
  );
  @override
  late final GeneratedColumn<String> debriefNote = GeneratedColumn<String>(
    'debrief_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aiAutomationBlueprintMeta =
      const VerificationMeta('aiAutomationBlueprint');
  @override
  late final GeneratedColumn<String> aiAutomationBlueprint =
      GeneratedColumn<String>(
        'ai_automation_blueprint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _qcStatusMeta = const VerificationMeta(
    'qcStatus',
  );
  @override
  late final GeneratedColumn<String> qcStatus = GeneratedColumn<String>(
    'qc_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qcGoodNotesMeta = const VerificationMeta(
    'qcGoodNotes',
  );
  @override
  late final GeneratedColumn<String> qcGoodNotes = GeneratedColumn<String>(
    'qc_good_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qcLacksNotesMeta = const VerificationMeta(
    'qcLacksNotes',
  );
  @override
  late final GeneratedColumn<String> qcLacksNotes = GeneratedColumn<String>(
    'qc_lacks_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qcImproveNotesMeta = const VerificationMeta(
    'qcImproveNotes',
  );
  @override
  late final GeneratedColumn<String> qcImproveNotes = GeneratedColumn<String>(
    'qc_improve_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    importanceScore,
    urgencyScore,
    priorityCategory,
    currentStage,
    durationValue,
    durationUnit,
    isBlocked,
    createdAt,
    scheduledAt,
    autoTriggerType,
    autoInputSchema,
    autoTriggerConditions,
    autoExecutionEnvironment,
    autoSandboxLogs,
    delegateDeliverableSpecs,
    delegationType,
    delegationAssignee,
    delegationNotes,
    delegatedAt,
    isDelegationComplete,
    delegationFeedback,
    delegateLinkedNotes,
    includeAttachedNotes,
    delegateReviewDeadline,
    delegationEscalationLog,
    debriefNote,
    aiAutomationBlueprint,
    qcStatus,
    qcGoodNotes,
    qcLacksNotes,
    qcImproveNotes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TasksTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('importance_score')) {
      context.handle(
        _importanceScoreMeta,
        importanceScore.isAcceptableOrUnknown(
          data['importance_score']!,
          _importanceScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importanceScoreMeta);
    }
    if (data.containsKey('urgency_score')) {
      context.handle(
        _urgencyScoreMeta,
        urgencyScore.isAcceptableOrUnknown(
          data['urgency_score']!,
          _urgencyScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_urgencyScoreMeta);
    }
    if (data.containsKey('duration_value')) {
      context.handle(
        _durationValueMeta,
        durationValue.isAcceptableOrUnknown(
          data['duration_value']!,
          _durationValueMeta,
        ),
      );
    }
    if (data.containsKey('is_blocked')) {
      context.handle(
        _isBlockedMeta,
        isBlocked.isAcceptableOrUnknown(data['is_blocked']!, _isBlockedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
        _scheduledAtMeta,
        scheduledAt.isAcceptableOrUnknown(
          data['scheduled_at']!,
          _scheduledAtMeta,
        ),
      );
    }
    if (data.containsKey('auto_trigger_type')) {
      context.handle(
        _autoTriggerTypeMeta,
        autoTriggerType.isAcceptableOrUnknown(
          data['auto_trigger_type']!,
          _autoTriggerTypeMeta,
        ),
      );
    }
    if (data.containsKey('auto_input_schema')) {
      context.handle(
        _autoInputSchemaMeta,
        autoInputSchema.isAcceptableOrUnknown(
          data['auto_input_schema']!,
          _autoInputSchemaMeta,
        ),
      );
    }
    if (data.containsKey('auto_trigger_conditions')) {
      context.handle(
        _autoTriggerConditionsMeta,
        autoTriggerConditions.isAcceptableOrUnknown(
          data['auto_trigger_conditions']!,
          _autoTriggerConditionsMeta,
        ),
      );
    }
    if (data.containsKey('auto_execution_environment')) {
      context.handle(
        _autoExecutionEnvironmentMeta,
        autoExecutionEnvironment.isAcceptableOrUnknown(
          data['auto_execution_environment']!,
          _autoExecutionEnvironmentMeta,
        ),
      );
    }
    if (data.containsKey('auto_sandbox_logs')) {
      context.handle(
        _autoSandboxLogsMeta,
        autoSandboxLogs.isAcceptableOrUnknown(
          data['auto_sandbox_logs']!,
          _autoSandboxLogsMeta,
        ),
      );
    }
    if (data.containsKey('delegate_deliverable_specs')) {
      context.handle(
        _delegateDeliverableSpecsMeta,
        delegateDeliverableSpecs.isAcceptableOrUnknown(
          data['delegate_deliverable_specs']!,
          _delegateDeliverableSpecsMeta,
        ),
      );
    }
    if (data.containsKey('delegation_assignee')) {
      context.handle(
        _delegationAssigneeMeta,
        delegationAssignee.isAcceptableOrUnknown(
          data['delegation_assignee']!,
          _delegationAssigneeMeta,
        ),
      );
    }
    if (data.containsKey('delegation_notes')) {
      context.handle(
        _delegationNotesMeta,
        delegationNotes.isAcceptableOrUnknown(
          data['delegation_notes']!,
          _delegationNotesMeta,
        ),
      );
    }
    if (data.containsKey('delegated_at')) {
      context.handle(
        _delegatedAtMeta,
        delegatedAt.isAcceptableOrUnknown(
          data['delegated_at']!,
          _delegatedAtMeta,
        ),
      );
    }
    if (data.containsKey('is_delegation_complete')) {
      context.handle(
        _isDelegationCompleteMeta,
        isDelegationComplete.isAcceptableOrUnknown(
          data['is_delegation_complete']!,
          _isDelegationCompleteMeta,
        ),
      );
    }
    if (data.containsKey('delegation_feedback')) {
      context.handle(
        _delegationFeedbackMeta,
        delegationFeedback.isAcceptableOrUnknown(
          data['delegation_feedback']!,
          _delegationFeedbackMeta,
        ),
      );
    }
    if (data.containsKey('delegate_linked_notes')) {
      context.handle(
        _delegateLinkedNotesMeta,
        delegateLinkedNotes.isAcceptableOrUnknown(
          data['delegate_linked_notes']!,
          _delegateLinkedNotesMeta,
        ),
      );
    }
    if (data.containsKey('include_attached_notes')) {
      context.handle(
        _includeAttachedNotesMeta,
        includeAttachedNotes.isAcceptableOrUnknown(
          data['include_attached_notes']!,
          _includeAttachedNotesMeta,
        ),
      );
    }
    if (data.containsKey('delegate_review_deadline')) {
      context.handle(
        _delegateReviewDeadlineMeta,
        delegateReviewDeadline.isAcceptableOrUnknown(
          data['delegate_review_deadline']!,
          _delegateReviewDeadlineMeta,
        ),
      );
    }
    if (data.containsKey('delegation_escalation_log')) {
      context.handle(
        _delegationEscalationLogMeta,
        delegationEscalationLog.isAcceptableOrUnknown(
          data['delegation_escalation_log']!,
          _delegationEscalationLogMeta,
        ),
      );
    }
    if (data.containsKey('debrief_note')) {
      context.handle(
        _debriefNoteMeta,
        debriefNote.isAcceptableOrUnknown(
          data['debrief_note']!,
          _debriefNoteMeta,
        ),
      );
    }
    if (data.containsKey('ai_automation_blueprint')) {
      context.handle(
        _aiAutomationBlueprintMeta,
        aiAutomationBlueprint.isAcceptableOrUnknown(
          data['ai_automation_blueprint']!,
          _aiAutomationBlueprintMeta,
        ),
      );
    }
    if (data.containsKey('qc_status')) {
      context.handle(
        _qcStatusMeta,
        qcStatus.isAcceptableOrUnknown(data['qc_status']!, _qcStatusMeta),
      );
    }
    if (data.containsKey('qc_good_notes')) {
      context.handle(
        _qcGoodNotesMeta,
        qcGoodNotes.isAcceptableOrUnknown(
          data['qc_good_notes']!,
          _qcGoodNotesMeta,
        ),
      );
    }
    if (data.containsKey('qc_lacks_notes')) {
      context.handle(
        _qcLacksNotesMeta,
        qcLacksNotes.isAcceptableOrUnknown(
          data['qc_lacks_notes']!,
          _qcLacksNotesMeta,
        ),
      );
    }
    if (data.containsKey('qc_improve_notes')) {
      context.handle(
        _qcImproveNotesMeta,
        qcImproveNotes.isAcceptableOrUnknown(
          data['qc_improve_notes']!,
          _qcImproveNotesMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TasksTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TasksTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      importanceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}importance_score'],
      )!,
      urgencyScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urgency_score'],
      )!,
      priorityCategory: $TasksTableTable.$converterpriorityCategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}priority_category'],
        )!,
      ),
      currentStage: $TasksTableTable.$convertercurrentStage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}current_stage'],
        )!,
      ),
      durationValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_value'],
      )!,
      durationUnit: $TasksTableTable.$converterdurationUnit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}duration_unit'],
        )!,
      ),
      isBlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_blocked'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      scheduledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_at'],
      ),
      autoTriggerType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_trigger_type'],
      ),
      autoInputSchema: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_input_schema'],
      ),
      autoTriggerConditions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_trigger_conditions'],
      ),
      autoExecutionEnvironment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_execution_environment'],
      ),
      autoSandboxLogs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_sandbox_logs'],
      ),
      delegateDeliverableSpecs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegate_deliverable_specs'],
      ),
      delegationType: $TasksTableTable.$converterdelegationTypen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}delegation_type'],
        ),
      ),
      delegationAssignee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegation_assignee'],
      ),
      delegationNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegation_notes'],
      ),
      delegatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}delegated_at'],
      ),
      isDelegationComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_delegation_complete'],
      )!,
      delegationFeedback: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegation_feedback'],
      ),
      delegateLinkedNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegate_linked_notes'],
      ),
      includeAttachedNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}include_attached_notes'],
      )!,
      delegateReviewDeadline: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}delegate_review_deadline'],
      ),
      delegationEscalationLog: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delegation_escalation_log'],
      ),
      debriefNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}debrief_note'],
      ),
      aiAutomationBlueprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_automation_blueprint'],
      ),
      qcStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qc_status'],
      ),
      qcGoodNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qc_good_notes'],
      ),
      qcLacksNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qc_lacks_notes'],
      ),
      qcImproveNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qc_improve_notes'],
      ),
    );
  }

  @override
  $TasksTableTable createAlias(String alias) {
    return $TasksTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PriorityEnum, String, String>
  $converterpriorityCategory = const EnumNameConverter<PriorityEnum>(
    PriorityEnum.values,
  );
  static JsonTypeConverter2<StageEnum, String, String> $convertercurrentStage =
      const EnumNameConverter<StageEnum>(StageEnum.values);
  static JsonTypeConverter2<DurationUnit, String, String>
  $converterdurationUnit = const EnumNameConverter<DurationUnit>(
    DurationUnit.values,
  );
  static JsonTypeConverter2<DelegationType, String, String>
  $converterdelegationType = const EnumNameConverter<DelegationType>(
    DelegationType.values,
  );
  static JsonTypeConverter2<DelegationType?, String?, String?>
  $converterdelegationTypen = JsonTypeConverter2.asNullable(
    $converterdelegationType,
  );
}

class TasksTableData extends DataClass implements Insertable<TasksTableData> {
  final String id;
  final String title;
  final String description;
  final int importanceScore;
  final int urgencyScore;
  final PriorityEnum priorityCategory;
  final StageEnum currentStage;
  final int durationValue;
  final DurationUnit durationUnit;
  final bool isBlocked;
  final DateTime createdAt;
  final DateTime? scheduledAt;
  final String? autoTriggerType;
  final String? autoInputSchema;
  final String? autoTriggerConditions;
  final String? autoExecutionEnvironment;
  final String? autoSandboxLogs;
  final String? delegateDeliverableSpecs;
  final DelegationType? delegationType;
  final String? delegationAssignee;
  final String? delegationNotes;
  final DateTime? delegatedAt;
  final bool isDelegationComplete;
  final String? delegationFeedback;
  final String? delegateLinkedNotes;
  final bool includeAttachedNotes;
  final DateTime? delegateReviewDeadline;
  final String? delegationEscalationLog;
  final String? debriefNote;
  final String? aiAutomationBlueprint;
  final String? qcStatus;
  final String? qcGoodNotes;
  final String? qcLacksNotes;
  final String? qcImproveNotes;
  const TasksTableData({
    required this.id,
    required this.title,
    required this.description,
    required this.importanceScore,
    required this.urgencyScore,
    required this.priorityCategory,
    required this.currentStage,
    required this.durationValue,
    required this.durationUnit,
    required this.isBlocked,
    required this.createdAt,
    this.scheduledAt,
    this.autoTriggerType,
    this.autoInputSchema,
    this.autoTriggerConditions,
    this.autoExecutionEnvironment,
    this.autoSandboxLogs,
    this.delegateDeliverableSpecs,
    this.delegationType,
    this.delegationAssignee,
    this.delegationNotes,
    this.delegatedAt,
    required this.isDelegationComplete,
    this.delegationFeedback,
    this.delegateLinkedNotes,
    required this.includeAttachedNotes,
    this.delegateReviewDeadline,
    this.delegationEscalationLog,
    this.debriefNote,
    this.aiAutomationBlueprint,
    this.qcStatus,
    this.qcGoodNotes,
    this.qcLacksNotes,
    this.qcImproveNotes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['importance_score'] = Variable<int>(importanceScore);
    map['urgency_score'] = Variable<int>(urgencyScore);
    {
      map['priority_category'] = Variable<String>(
        $TasksTableTable.$converterpriorityCategory.toSql(priorityCategory),
      );
    }
    {
      map['current_stage'] = Variable<String>(
        $TasksTableTable.$convertercurrentStage.toSql(currentStage),
      );
    }
    map['duration_value'] = Variable<int>(durationValue);
    {
      map['duration_unit'] = Variable<String>(
        $TasksTableTable.$converterdurationUnit.toSql(durationUnit),
      );
    }
    map['is_blocked'] = Variable<bool>(isBlocked);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || scheduledAt != null) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    }
    if (!nullToAbsent || autoTriggerType != null) {
      map['auto_trigger_type'] = Variable<String>(autoTriggerType);
    }
    if (!nullToAbsent || autoInputSchema != null) {
      map['auto_input_schema'] = Variable<String>(autoInputSchema);
    }
    if (!nullToAbsent || autoTriggerConditions != null) {
      map['auto_trigger_conditions'] = Variable<String>(autoTriggerConditions);
    }
    if (!nullToAbsent || autoExecutionEnvironment != null) {
      map['auto_execution_environment'] = Variable<String>(
        autoExecutionEnvironment,
      );
    }
    if (!nullToAbsent || autoSandboxLogs != null) {
      map['auto_sandbox_logs'] = Variable<String>(autoSandboxLogs);
    }
    if (!nullToAbsent || delegateDeliverableSpecs != null) {
      map['delegate_deliverable_specs'] = Variable<String>(
        delegateDeliverableSpecs,
      );
    }
    if (!nullToAbsent || delegationType != null) {
      map['delegation_type'] = Variable<String>(
        $TasksTableTable.$converterdelegationTypen.toSql(delegationType),
      );
    }
    if (!nullToAbsent || delegationAssignee != null) {
      map['delegation_assignee'] = Variable<String>(delegationAssignee);
    }
    if (!nullToAbsent || delegationNotes != null) {
      map['delegation_notes'] = Variable<String>(delegationNotes);
    }
    if (!nullToAbsent || delegatedAt != null) {
      map['delegated_at'] = Variable<DateTime>(delegatedAt);
    }
    map['is_delegation_complete'] = Variable<bool>(isDelegationComplete);
    if (!nullToAbsent || delegationFeedback != null) {
      map['delegation_feedback'] = Variable<String>(delegationFeedback);
    }
    if (!nullToAbsent || delegateLinkedNotes != null) {
      map['delegate_linked_notes'] = Variable<String>(delegateLinkedNotes);
    }
    map['include_attached_notes'] = Variable<bool>(includeAttachedNotes);
    if (!nullToAbsent || delegateReviewDeadline != null) {
      map['delegate_review_deadline'] = Variable<DateTime>(
        delegateReviewDeadline,
      );
    }
    if (!nullToAbsent || delegationEscalationLog != null) {
      map['delegation_escalation_log'] = Variable<String>(
        delegationEscalationLog,
      );
    }
    if (!nullToAbsent || debriefNote != null) {
      map['debrief_note'] = Variable<String>(debriefNote);
    }
    if (!nullToAbsent || aiAutomationBlueprint != null) {
      map['ai_automation_blueprint'] = Variable<String>(aiAutomationBlueprint);
    }
    if (!nullToAbsent || qcStatus != null) {
      map['qc_status'] = Variable<String>(qcStatus);
    }
    if (!nullToAbsent || qcGoodNotes != null) {
      map['qc_good_notes'] = Variable<String>(qcGoodNotes);
    }
    if (!nullToAbsent || qcLacksNotes != null) {
      map['qc_lacks_notes'] = Variable<String>(qcLacksNotes);
    }
    if (!nullToAbsent || qcImproveNotes != null) {
      map['qc_improve_notes'] = Variable<String>(qcImproveNotes);
    }
    return map;
  }

  TasksTableCompanion toCompanion(bool nullToAbsent) {
    return TasksTableCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      importanceScore: Value(importanceScore),
      urgencyScore: Value(urgencyScore),
      priorityCategory: Value(priorityCategory),
      currentStage: Value(currentStage),
      durationValue: Value(durationValue),
      durationUnit: Value(durationUnit),
      isBlocked: Value(isBlocked),
      createdAt: Value(createdAt),
      scheduledAt: scheduledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledAt),
      autoTriggerType: autoTriggerType == null && nullToAbsent
          ? const Value.absent()
          : Value(autoTriggerType),
      autoInputSchema: autoInputSchema == null && nullToAbsent
          ? const Value.absent()
          : Value(autoInputSchema),
      autoTriggerConditions: autoTriggerConditions == null && nullToAbsent
          ? const Value.absent()
          : Value(autoTriggerConditions),
      autoExecutionEnvironment: autoExecutionEnvironment == null && nullToAbsent
          ? const Value.absent()
          : Value(autoExecutionEnvironment),
      autoSandboxLogs: autoSandboxLogs == null && nullToAbsent
          ? const Value.absent()
          : Value(autoSandboxLogs),
      delegateDeliverableSpecs: delegateDeliverableSpecs == null && nullToAbsent
          ? const Value.absent()
          : Value(delegateDeliverableSpecs),
      delegationType: delegationType == null && nullToAbsent
          ? const Value.absent()
          : Value(delegationType),
      delegationAssignee: delegationAssignee == null && nullToAbsent
          ? const Value.absent()
          : Value(delegationAssignee),
      delegationNotes: delegationNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(delegationNotes),
      delegatedAt: delegatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(delegatedAt),
      isDelegationComplete: Value(isDelegationComplete),
      delegationFeedback: delegationFeedback == null && nullToAbsent
          ? const Value.absent()
          : Value(delegationFeedback),
      delegateLinkedNotes: delegateLinkedNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(delegateLinkedNotes),
      includeAttachedNotes: Value(includeAttachedNotes),
      delegateReviewDeadline: delegateReviewDeadline == null && nullToAbsent
          ? const Value.absent()
          : Value(delegateReviewDeadline),
      delegationEscalationLog: delegationEscalationLog == null && nullToAbsent
          ? const Value.absent()
          : Value(delegationEscalationLog),
      debriefNote: debriefNote == null && nullToAbsent
          ? const Value.absent()
          : Value(debriefNote),
      aiAutomationBlueprint: aiAutomationBlueprint == null && nullToAbsent
          ? const Value.absent()
          : Value(aiAutomationBlueprint),
      qcStatus: qcStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(qcStatus),
      qcGoodNotes: qcGoodNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(qcGoodNotes),
      qcLacksNotes: qcLacksNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(qcLacksNotes),
      qcImproveNotes: qcImproveNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(qcImproveNotes),
    );
  }

  factory TasksTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TasksTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      importanceScore: serializer.fromJson<int>(json['importanceScore']),
      urgencyScore: serializer.fromJson<int>(json['urgencyScore']),
      priorityCategory: $TasksTableTable.$converterpriorityCategory.fromJson(
        serializer.fromJson<String>(json['priorityCategory']),
      ),
      currentStage: $TasksTableTable.$convertercurrentStage.fromJson(
        serializer.fromJson<String>(json['currentStage']),
      ),
      durationValue: serializer.fromJson<int>(json['durationValue']),
      durationUnit: $TasksTableTable.$converterdurationUnit.fromJson(
        serializer.fromJson<String>(json['durationUnit']),
      ),
      isBlocked: serializer.fromJson<bool>(json['isBlocked']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      scheduledAt: serializer.fromJson<DateTime?>(json['scheduledAt']),
      autoTriggerType: serializer.fromJson<String?>(json['autoTriggerType']),
      autoInputSchema: serializer.fromJson<String?>(json['autoInputSchema']),
      autoTriggerConditions: serializer.fromJson<String?>(
        json['autoTriggerConditions'],
      ),
      autoExecutionEnvironment: serializer.fromJson<String?>(
        json['autoExecutionEnvironment'],
      ),
      autoSandboxLogs: serializer.fromJson<String?>(json['autoSandboxLogs']),
      delegateDeliverableSpecs: serializer.fromJson<String?>(
        json['delegateDeliverableSpecs'],
      ),
      delegationType: $TasksTableTable.$converterdelegationTypen.fromJson(
        serializer.fromJson<String?>(json['delegationType']),
      ),
      delegationAssignee: serializer.fromJson<String?>(
        json['delegationAssignee'],
      ),
      delegationNotes: serializer.fromJson<String?>(json['delegationNotes']),
      delegatedAt: serializer.fromJson<DateTime?>(json['delegatedAt']),
      isDelegationComplete: serializer.fromJson<bool>(
        json['isDelegationComplete'],
      ),
      delegationFeedback: serializer.fromJson<String?>(
        json['delegationFeedback'],
      ),
      delegateLinkedNotes: serializer.fromJson<String?>(
        json['delegateLinkedNotes'],
      ),
      includeAttachedNotes: serializer.fromJson<bool>(
        json['includeAttachedNotes'],
      ),
      delegateReviewDeadline: serializer.fromJson<DateTime?>(
        json['delegateReviewDeadline'],
      ),
      delegationEscalationLog: serializer.fromJson<String?>(
        json['delegationEscalationLog'],
      ),
      debriefNote: serializer.fromJson<String?>(json['debriefNote']),
      aiAutomationBlueprint: serializer.fromJson<String?>(
        json['aiAutomationBlueprint'],
      ),
      qcStatus: serializer.fromJson<String?>(json['qcStatus']),
      qcGoodNotes: serializer.fromJson<String?>(json['qcGoodNotes']),
      qcLacksNotes: serializer.fromJson<String?>(json['qcLacksNotes']),
      qcImproveNotes: serializer.fromJson<String?>(json['qcImproveNotes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'importanceScore': serializer.toJson<int>(importanceScore),
      'urgencyScore': serializer.toJson<int>(urgencyScore),
      'priorityCategory': serializer.toJson<String>(
        $TasksTableTable.$converterpriorityCategory.toJson(priorityCategory),
      ),
      'currentStage': serializer.toJson<String>(
        $TasksTableTable.$convertercurrentStage.toJson(currentStage),
      ),
      'durationValue': serializer.toJson<int>(durationValue),
      'durationUnit': serializer.toJson<String>(
        $TasksTableTable.$converterdurationUnit.toJson(durationUnit),
      ),
      'isBlocked': serializer.toJson<bool>(isBlocked),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'scheduledAt': serializer.toJson<DateTime?>(scheduledAt),
      'autoTriggerType': serializer.toJson<String?>(autoTriggerType),
      'autoInputSchema': serializer.toJson<String?>(autoInputSchema),
      'autoTriggerConditions': serializer.toJson<String?>(
        autoTriggerConditions,
      ),
      'autoExecutionEnvironment': serializer.toJson<String?>(
        autoExecutionEnvironment,
      ),
      'autoSandboxLogs': serializer.toJson<String?>(autoSandboxLogs),
      'delegateDeliverableSpecs': serializer.toJson<String?>(
        delegateDeliverableSpecs,
      ),
      'delegationType': serializer.toJson<String?>(
        $TasksTableTable.$converterdelegationTypen.toJson(delegationType),
      ),
      'delegationAssignee': serializer.toJson<String?>(delegationAssignee),
      'delegationNotes': serializer.toJson<String?>(delegationNotes),
      'delegatedAt': serializer.toJson<DateTime?>(delegatedAt),
      'isDelegationComplete': serializer.toJson<bool>(isDelegationComplete),
      'delegationFeedback': serializer.toJson<String?>(delegationFeedback),
      'delegateLinkedNotes': serializer.toJson<String?>(delegateLinkedNotes),
      'includeAttachedNotes': serializer.toJson<bool>(includeAttachedNotes),
      'delegateReviewDeadline': serializer.toJson<DateTime?>(
        delegateReviewDeadline,
      ),
      'delegationEscalationLog': serializer.toJson<String?>(
        delegationEscalationLog,
      ),
      'debriefNote': serializer.toJson<String?>(debriefNote),
      'aiAutomationBlueprint': serializer.toJson<String?>(
        aiAutomationBlueprint,
      ),
      'qcStatus': serializer.toJson<String?>(qcStatus),
      'qcGoodNotes': serializer.toJson<String?>(qcGoodNotes),
      'qcLacksNotes': serializer.toJson<String?>(qcLacksNotes),
      'qcImproveNotes': serializer.toJson<String?>(qcImproveNotes),
    };
  }

  TasksTableData copyWith({
    String? id,
    String? title,
    String? description,
    int? importanceScore,
    int? urgencyScore,
    PriorityEnum? priorityCategory,
    StageEnum? currentStage,
    int? durationValue,
    DurationUnit? durationUnit,
    bool? isBlocked,
    DateTime? createdAt,
    Value<DateTime?> scheduledAt = const Value.absent(),
    Value<String?> autoTriggerType = const Value.absent(),
    Value<String?> autoInputSchema = const Value.absent(),
    Value<String?> autoTriggerConditions = const Value.absent(),
    Value<String?> autoExecutionEnvironment = const Value.absent(),
    Value<String?> autoSandboxLogs = const Value.absent(),
    Value<String?> delegateDeliverableSpecs = const Value.absent(),
    Value<DelegationType?> delegationType = const Value.absent(),
    Value<String?> delegationAssignee = const Value.absent(),
    Value<String?> delegationNotes = const Value.absent(),
    Value<DateTime?> delegatedAt = const Value.absent(),
    bool? isDelegationComplete,
    Value<String?> delegationFeedback = const Value.absent(),
    Value<String?> delegateLinkedNotes = const Value.absent(),
    bool? includeAttachedNotes,
    Value<DateTime?> delegateReviewDeadline = const Value.absent(),
    Value<String?> delegationEscalationLog = const Value.absent(),
    Value<String?> debriefNote = const Value.absent(),
    Value<String?> aiAutomationBlueprint = const Value.absent(),
    Value<String?> qcStatus = const Value.absent(),
    Value<String?> qcGoodNotes = const Value.absent(),
    Value<String?> qcLacksNotes = const Value.absent(),
    Value<String?> qcImproveNotes = const Value.absent(),
  }) => TasksTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    importanceScore: importanceScore ?? this.importanceScore,
    urgencyScore: urgencyScore ?? this.urgencyScore,
    priorityCategory: priorityCategory ?? this.priorityCategory,
    currentStage: currentStage ?? this.currentStage,
    durationValue: durationValue ?? this.durationValue,
    durationUnit: durationUnit ?? this.durationUnit,
    isBlocked: isBlocked ?? this.isBlocked,
    createdAt: createdAt ?? this.createdAt,
    scheduledAt: scheduledAt.present ? scheduledAt.value : this.scheduledAt,
    autoTriggerType: autoTriggerType.present
        ? autoTriggerType.value
        : this.autoTriggerType,
    autoInputSchema: autoInputSchema.present
        ? autoInputSchema.value
        : this.autoInputSchema,
    autoTriggerConditions: autoTriggerConditions.present
        ? autoTriggerConditions.value
        : this.autoTriggerConditions,
    autoExecutionEnvironment: autoExecutionEnvironment.present
        ? autoExecutionEnvironment.value
        : this.autoExecutionEnvironment,
    autoSandboxLogs: autoSandboxLogs.present
        ? autoSandboxLogs.value
        : this.autoSandboxLogs,
    delegateDeliverableSpecs: delegateDeliverableSpecs.present
        ? delegateDeliverableSpecs.value
        : this.delegateDeliverableSpecs,
    delegationType: delegationType.present
        ? delegationType.value
        : this.delegationType,
    delegationAssignee: delegationAssignee.present
        ? delegationAssignee.value
        : this.delegationAssignee,
    delegationNotes: delegationNotes.present
        ? delegationNotes.value
        : this.delegationNotes,
    delegatedAt: delegatedAt.present ? delegatedAt.value : this.delegatedAt,
    isDelegationComplete: isDelegationComplete ?? this.isDelegationComplete,
    delegationFeedback: delegationFeedback.present
        ? delegationFeedback.value
        : this.delegationFeedback,
    delegateLinkedNotes: delegateLinkedNotes.present
        ? delegateLinkedNotes.value
        : this.delegateLinkedNotes,
    includeAttachedNotes: includeAttachedNotes ?? this.includeAttachedNotes,
    delegateReviewDeadline: delegateReviewDeadline.present
        ? delegateReviewDeadline.value
        : this.delegateReviewDeadline,
    delegationEscalationLog: delegationEscalationLog.present
        ? delegationEscalationLog.value
        : this.delegationEscalationLog,
    debriefNote: debriefNote.present ? debriefNote.value : this.debriefNote,
    aiAutomationBlueprint: aiAutomationBlueprint.present
        ? aiAutomationBlueprint.value
        : this.aiAutomationBlueprint,
    qcStatus: qcStatus.present ? qcStatus.value : this.qcStatus,
    qcGoodNotes: qcGoodNotes.present ? qcGoodNotes.value : this.qcGoodNotes,
    qcLacksNotes: qcLacksNotes.present ? qcLacksNotes.value : this.qcLacksNotes,
    qcImproveNotes: qcImproveNotes.present
        ? qcImproveNotes.value
        : this.qcImproveNotes,
  );
  TasksTableData copyWithCompanion(TasksTableCompanion data) {
    return TasksTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      importanceScore: data.importanceScore.present
          ? data.importanceScore.value
          : this.importanceScore,
      urgencyScore: data.urgencyScore.present
          ? data.urgencyScore.value
          : this.urgencyScore,
      priorityCategory: data.priorityCategory.present
          ? data.priorityCategory.value
          : this.priorityCategory,
      currentStage: data.currentStage.present
          ? data.currentStage.value
          : this.currentStage,
      durationValue: data.durationValue.present
          ? data.durationValue.value
          : this.durationValue,
      durationUnit: data.durationUnit.present
          ? data.durationUnit.value
          : this.durationUnit,
      isBlocked: data.isBlocked.present ? data.isBlocked.value : this.isBlocked,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      scheduledAt: data.scheduledAt.present
          ? data.scheduledAt.value
          : this.scheduledAt,
      autoTriggerType: data.autoTriggerType.present
          ? data.autoTriggerType.value
          : this.autoTriggerType,
      autoInputSchema: data.autoInputSchema.present
          ? data.autoInputSchema.value
          : this.autoInputSchema,
      autoTriggerConditions: data.autoTriggerConditions.present
          ? data.autoTriggerConditions.value
          : this.autoTriggerConditions,
      autoExecutionEnvironment: data.autoExecutionEnvironment.present
          ? data.autoExecutionEnvironment.value
          : this.autoExecutionEnvironment,
      autoSandboxLogs: data.autoSandboxLogs.present
          ? data.autoSandboxLogs.value
          : this.autoSandboxLogs,
      delegateDeliverableSpecs: data.delegateDeliverableSpecs.present
          ? data.delegateDeliverableSpecs.value
          : this.delegateDeliverableSpecs,
      delegationType: data.delegationType.present
          ? data.delegationType.value
          : this.delegationType,
      delegationAssignee: data.delegationAssignee.present
          ? data.delegationAssignee.value
          : this.delegationAssignee,
      delegationNotes: data.delegationNotes.present
          ? data.delegationNotes.value
          : this.delegationNotes,
      delegatedAt: data.delegatedAt.present
          ? data.delegatedAt.value
          : this.delegatedAt,
      isDelegationComplete: data.isDelegationComplete.present
          ? data.isDelegationComplete.value
          : this.isDelegationComplete,
      delegationFeedback: data.delegationFeedback.present
          ? data.delegationFeedback.value
          : this.delegationFeedback,
      delegateLinkedNotes: data.delegateLinkedNotes.present
          ? data.delegateLinkedNotes.value
          : this.delegateLinkedNotes,
      includeAttachedNotes: data.includeAttachedNotes.present
          ? data.includeAttachedNotes.value
          : this.includeAttachedNotes,
      delegateReviewDeadline: data.delegateReviewDeadline.present
          ? data.delegateReviewDeadline.value
          : this.delegateReviewDeadline,
      delegationEscalationLog: data.delegationEscalationLog.present
          ? data.delegationEscalationLog.value
          : this.delegationEscalationLog,
      debriefNote: data.debriefNote.present
          ? data.debriefNote.value
          : this.debriefNote,
      aiAutomationBlueprint: data.aiAutomationBlueprint.present
          ? data.aiAutomationBlueprint.value
          : this.aiAutomationBlueprint,
      qcStatus: data.qcStatus.present ? data.qcStatus.value : this.qcStatus,
      qcGoodNotes: data.qcGoodNotes.present
          ? data.qcGoodNotes.value
          : this.qcGoodNotes,
      qcLacksNotes: data.qcLacksNotes.present
          ? data.qcLacksNotes.value
          : this.qcLacksNotes,
      qcImproveNotes: data.qcImproveNotes.present
          ? data.qcImproveNotes.value
          : this.qcImproveNotes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TasksTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('importanceScore: $importanceScore, ')
          ..write('urgencyScore: $urgencyScore, ')
          ..write('priorityCategory: $priorityCategory, ')
          ..write('currentStage: $currentStage, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('createdAt: $createdAt, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('autoTriggerType: $autoTriggerType, ')
          ..write('autoInputSchema: $autoInputSchema, ')
          ..write('autoTriggerConditions: $autoTriggerConditions, ')
          ..write('autoExecutionEnvironment: $autoExecutionEnvironment, ')
          ..write('autoSandboxLogs: $autoSandboxLogs, ')
          ..write('delegateDeliverableSpecs: $delegateDeliverableSpecs, ')
          ..write('delegationType: $delegationType, ')
          ..write('delegationAssignee: $delegationAssignee, ')
          ..write('delegationNotes: $delegationNotes, ')
          ..write('delegatedAt: $delegatedAt, ')
          ..write('isDelegationComplete: $isDelegationComplete, ')
          ..write('delegationFeedback: $delegationFeedback, ')
          ..write('delegateLinkedNotes: $delegateLinkedNotes, ')
          ..write('includeAttachedNotes: $includeAttachedNotes, ')
          ..write('delegateReviewDeadline: $delegateReviewDeadline, ')
          ..write('delegationEscalationLog: $delegationEscalationLog, ')
          ..write('debriefNote: $debriefNote, ')
          ..write('aiAutomationBlueprint: $aiAutomationBlueprint, ')
          ..write('qcStatus: $qcStatus, ')
          ..write('qcGoodNotes: $qcGoodNotes, ')
          ..write('qcLacksNotes: $qcLacksNotes, ')
          ..write('qcImproveNotes: $qcImproveNotes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    title,
    description,
    importanceScore,
    urgencyScore,
    priorityCategory,
    currentStage,
    durationValue,
    durationUnit,
    isBlocked,
    createdAt,
    scheduledAt,
    autoTriggerType,
    autoInputSchema,
    autoTriggerConditions,
    autoExecutionEnvironment,
    autoSandboxLogs,
    delegateDeliverableSpecs,
    delegationType,
    delegationAssignee,
    delegationNotes,
    delegatedAt,
    isDelegationComplete,
    delegationFeedback,
    delegateLinkedNotes,
    includeAttachedNotes,
    delegateReviewDeadline,
    delegationEscalationLog,
    debriefNote,
    aiAutomationBlueprint,
    qcStatus,
    qcGoodNotes,
    qcLacksNotes,
    qcImproveNotes,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TasksTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.importanceScore == this.importanceScore &&
          other.urgencyScore == this.urgencyScore &&
          other.priorityCategory == this.priorityCategory &&
          other.currentStage == this.currentStage &&
          other.durationValue == this.durationValue &&
          other.durationUnit == this.durationUnit &&
          other.isBlocked == this.isBlocked &&
          other.createdAt == this.createdAt &&
          other.scheduledAt == this.scheduledAt &&
          other.autoTriggerType == this.autoTriggerType &&
          other.autoInputSchema == this.autoInputSchema &&
          other.autoTriggerConditions == this.autoTriggerConditions &&
          other.autoExecutionEnvironment == this.autoExecutionEnvironment &&
          other.autoSandboxLogs == this.autoSandboxLogs &&
          other.delegateDeliverableSpecs == this.delegateDeliverableSpecs &&
          other.delegationType == this.delegationType &&
          other.delegationAssignee == this.delegationAssignee &&
          other.delegationNotes == this.delegationNotes &&
          other.delegatedAt == this.delegatedAt &&
          other.isDelegationComplete == this.isDelegationComplete &&
          other.delegationFeedback == this.delegationFeedback &&
          other.delegateLinkedNotes == this.delegateLinkedNotes &&
          other.includeAttachedNotes == this.includeAttachedNotes &&
          other.delegateReviewDeadline == this.delegateReviewDeadline &&
          other.delegationEscalationLog == this.delegationEscalationLog &&
          other.debriefNote == this.debriefNote &&
          other.aiAutomationBlueprint == this.aiAutomationBlueprint &&
          other.qcStatus == this.qcStatus &&
          other.qcGoodNotes == this.qcGoodNotes &&
          other.qcLacksNotes == this.qcLacksNotes &&
          other.qcImproveNotes == this.qcImproveNotes);
}

class TasksTableCompanion extends UpdateCompanion<TasksTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<int> importanceScore;
  final Value<int> urgencyScore;
  final Value<PriorityEnum> priorityCategory;
  final Value<StageEnum> currentStage;
  final Value<int> durationValue;
  final Value<DurationUnit> durationUnit;
  final Value<bool> isBlocked;
  final Value<DateTime> createdAt;
  final Value<DateTime?> scheduledAt;
  final Value<String?> autoTriggerType;
  final Value<String?> autoInputSchema;
  final Value<String?> autoTriggerConditions;
  final Value<String?> autoExecutionEnvironment;
  final Value<String?> autoSandboxLogs;
  final Value<String?> delegateDeliverableSpecs;
  final Value<DelegationType?> delegationType;
  final Value<String?> delegationAssignee;
  final Value<String?> delegationNotes;
  final Value<DateTime?> delegatedAt;
  final Value<bool> isDelegationComplete;
  final Value<String?> delegationFeedback;
  final Value<String?> delegateLinkedNotes;
  final Value<bool> includeAttachedNotes;
  final Value<DateTime?> delegateReviewDeadline;
  final Value<String?> delegationEscalationLog;
  final Value<String?> debriefNote;
  final Value<String?> aiAutomationBlueprint;
  final Value<String?> qcStatus;
  final Value<String?> qcGoodNotes;
  final Value<String?> qcLacksNotes;
  final Value<String?> qcImproveNotes;
  final Value<int> rowid;
  const TasksTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.importanceScore = const Value.absent(),
    this.urgencyScore = const Value.absent(),
    this.priorityCategory = const Value.absent(),
    this.currentStage = const Value.absent(),
    this.durationValue = const Value.absent(),
    this.durationUnit = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.autoTriggerType = const Value.absent(),
    this.autoInputSchema = const Value.absent(),
    this.autoTriggerConditions = const Value.absent(),
    this.autoExecutionEnvironment = const Value.absent(),
    this.autoSandboxLogs = const Value.absent(),
    this.delegateDeliverableSpecs = const Value.absent(),
    this.delegationType = const Value.absent(),
    this.delegationAssignee = const Value.absent(),
    this.delegationNotes = const Value.absent(),
    this.delegatedAt = const Value.absent(),
    this.isDelegationComplete = const Value.absent(),
    this.delegationFeedback = const Value.absent(),
    this.delegateLinkedNotes = const Value.absent(),
    this.includeAttachedNotes = const Value.absent(),
    this.delegateReviewDeadline = const Value.absent(),
    this.delegationEscalationLog = const Value.absent(),
    this.debriefNote = const Value.absent(),
    this.aiAutomationBlueprint = const Value.absent(),
    this.qcStatus = const Value.absent(),
    this.qcGoodNotes = const Value.absent(),
    this.qcLacksNotes = const Value.absent(),
    this.qcImproveNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TasksTableCompanion.insert({
    required String id,
    required String title,
    this.description = const Value.absent(),
    required int importanceScore,
    required int urgencyScore,
    required PriorityEnum priorityCategory,
    this.currentStage = const Value.absent(),
    this.durationValue = const Value.absent(),
    this.durationUnit = const Value.absent(),
    this.isBlocked = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.autoTriggerType = const Value.absent(),
    this.autoInputSchema = const Value.absent(),
    this.autoTriggerConditions = const Value.absent(),
    this.autoExecutionEnvironment = const Value.absent(),
    this.autoSandboxLogs = const Value.absent(),
    this.delegateDeliverableSpecs = const Value.absent(),
    this.delegationType = const Value.absent(),
    this.delegationAssignee = const Value.absent(),
    this.delegationNotes = const Value.absent(),
    this.delegatedAt = const Value.absent(),
    this.isDelegationComplete = const Value.absent(),
    this.delegationFeedback = const Value.absent(),
    this.delegateLinkedNotes = const Value.absent(),
    this.includeAttachedNotes = const Value.absent(),
    this.delegateReviewDeadline = const Value.absent(),
    this.delegationEscalationLog = const Value.absent(),
    this.debriefNote = const Value.absent(),
    this.aiAutomationBlueprint = const Value.absent(),
    this.qcStatus = const Value.absent(),
    this.qcGoodNotes = const Value.absent(),
    this.qcLacksNotes = const Value.absent(),
    this.qcImproveNotes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       importanceScore = Value(importanceScore),
       urgencyScore = Value(urgencyScore),
       priorityCategory = Value(priorityCategory);
  static Insertable<TasksTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<int>? importanceScore,
    Expression<int>? urgencyScore,
    Expression<String>? priorityCategory,
    Expression<String>? currentStage,
    Expression<int>? durationValue,
    Expression<String>? durationUnit,
    Expression<bool>? isBlocked,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? scheduledAt,
    Expression<String>? autoTriggerType,
    Expression<String>? autoInputSchema,
    Expression<String>? autoTriggerConditions,
    Expression<String>? autoExecutionEnvironment,
    Expression<String>? autoSandboxLogs,
    Expression<String>? delegateDeliverableSpecs,
    Expression<String>? delegationType,
    Expression<String>? delegationAssignee,
    Expression<String>? delegationNotes,
    Expression<DateTime>? delegatedAt,
    Expression<bool>? isDelegationComplete,
    Expression<String>? delegationFeedback,
    Expression<String>? delegateLinkedNotes,
    Expression<bool>? includeAttachedNotes,
    Expression<DateTime>? delegateReviewDeadline,
    Expression<String>? delegationEscalationLog,
    Expression<String>? debriefNote,
    Expression<String>? aiAutomationBlueprint,
    Expression<String>? qcStatus,
    Expression<String>? qcGoodNotes,
    Expression<String>? qcLacksNotes,
    Expression<String>? qcImproveNotes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (importanceScore != null) 'importance_score': importanceScore,
      if (urgencyScore != null) 'urgency_score': urgencyScore,
      if (priorityCategory != null) 'priority_category': priorityCategory,
      if (currentStage != null) 'current_stage': currentStage,
      if (durationValue != null) 'duration_value': durationValue,
      if (durationUnit != null) 'duration_unit': durationUnit,
      if (isBlocked != null) 'is_blocked': isBlocked,
      if (createdAt != null) 'created_at': createdAt,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (autoTriggerType != null) 'auto_trigger_type': autoTriggerType,
      if (autoInputSchema != null) 'auto_input_schema': autoInputSchema,
      if (autoTriggerConditions != null)
        'auto_trigger_conditions': autoTriggerConditions,
      if (autoExecutionEnvironment != null)
        'auto_execution_environment': autoExecutionEnvironment,
      if (autoSandboxLogs != null) 'auto_sandbox_logs': autoSandboxLogs,
      if (delegateDeliverableSpecs != null)
        'delegate_deliverable_specs': delegateDeliverableSpecs,
      if (delegationType != null) 'delegation_type': delegationType,
      if (delegationAssignee != null) 'delegation_assignee': delegationAssignee,
      if (delegationNotes != null) 'delegation_notes': delegationNotes,
      if (delegatedAt != null) 'delegated_at': delegatedAt,
      if (isDelegationComplete != null)
        'is_delegation_complete': isDelegationComplete,
      if (delegationFeedback != null) 'delegation_feedback': delegationFeedback,
      if (delegateLinkedNotes != null)
        'delegate_linked_notes': delegateLinkedNotes,
      if (includeAttachedNotes != null)
        'include_attached_notes': includeAttachedNotes,
      if (delegateReviewDeadline != null)
        'delegate_review_deadline': delegateReviewDeadline,
      if (delegationEscalationLog != null)
        'delegation_escalation_log': delegationEscalationLog,
      if (debriefNote != null) 'debrief_note': debriefNote,
      if (aiAutomationBlueprint != null)
        'ai_automation_blueprint': aiAutomationBlueprint,
      if (qcStatus != null) 'qc_status': qcStatus,
      if (qcGoodNotes != null) 'qc_good_notes': qcGoodNotes,
      if (qcLacksNotes != null) 'qc_lacks_notes': qcLacksNotes,
      if (qcImproveNotes != null) 'qc_improve_notes': qcImproveNotes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TasksTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<int>? importanceScore,
    Value<int>? urgencyScore,
    Value<PriorityEnum>? priorityCategory,
    Value<StageEnum>? currentStage,
    Value<int>? durationValue,
    Value<DurationUnit>? durationUnit,
    Value<bool>? isBlocked,
    Value<DateTime>? createdAt,
    Value<DateTime?>? scheduledAt,
    Value<String?>? autoTriggerType,
    Value<String?>? autoInputSchema,
    Value<String?>? autoTriggerConditions,
    Value<String?>? autoExecutionEnvironment,
    Value<String?>? autoSandboxLogs,
    Value<String?>? delegateDeliverableSpecs,
    Value<DelegationType?>? delegationType,
    Value<String?>? delegationAssignee,
    Value<String?>? delegationNotes,
    Value<DateTime?>? delegatedAt,
    Value<bool>? isDelegationComplete,
    Value<String?>? delegationFeedback,
    Value<String?>? delegateLinkedNotes,
    Value<bool>? includeAttachedNotes,
    Value<DateTime?>? delegateReviewDeadline,
    Value<String?>? delegationEscalationLog,
    Value<String?>? debriefNote,
    Value<String?>? aiAutomationBlueprint,
    Value<String?>? qcStatus,
    Value<String?>? qcGoodNotes,
    Value<String?>? qcLacksNotes,
    Value<String?>? qcImproveNotes,
    Value<int>? rowid,
  }) {
    return TasksTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      importanceScore: importanceScore ?? this.importanceScore,
      urgencyScore: urgencyScore ?? this.urgencyScore,
      priorityCategory: priorityCategory ?? this.priorityCategory,
      currentStage: currentStage ?? this.currentStage,
      durationValue: durationValue ?? this.durationValue,
      durationUnit: durationUnit ?? this.durationUnit,
      isBlocked: isBlocked ?? this.isBlocked,
      createdAt: createdAt ?? this.createdAt,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      autoTriggerType: autoTriggerType ?? this.autoTriggerType,
      autoInputSchema: autoInputSchema ?? this.autoInputSchema,
      autoTriggerConditions:
          autoTriggerConditions ?? this.autoTriggerConditions,
      autoExecutionEnvironment:
          autoExecutionEnvironment ?? this.autoExecutionEnvironment,
      autoSandboxLogs: autoSandboxLogs ?? this.autoSandboxLogs,
      delegateDeliverableSpecs:
          delegateDeliverableSpecs ?? this.delegateDeliverableSpecs,
      delegationType: delegationType ?? this.delegationType,
      delegationAssignee: delegationAssignee ?? this.delegationAssignee,
      delegationNotes: delegationNotes ?? this.delegationNotes,
      delegatedAt: delegatedAt ?? this.delegatedAt,
      isDelegationComplete: isDelegationComplete ?? this.isDelegationComplete,
      delegationFeedback: delegationFeedback ?? this.delegationFeedback,
      delegateLinkedNotes: delegateLinkedNotes ?? this.delegateLinkedNotes,
      includeAttachedNotes: includeAttachedNotes ?? this.includeAttachedNotes,
      delegateReviewDeadline:
          delegateReviewDeadline ?? this.delegateReviewDeadline,
      delegationEscalationLog:
          delegationEscalationLog ?? this.delegationEscalationLog,
      debriefNote: debriefNote ?? this.debriefNote,
      aiAutomationBlueprint:
          aiAutomationBlueprint ?? this.aiAutomationBlueprint,
      qcStatus: qcStatus ?? this.qcStatus,
      qcGoodNotes: qcGoodNotes ?? this.qcGoodNotes,
      qcLacksNotes: qcLacksNotes ?? this.qcLacksNotes,
      qcImproveNotes: qcImproveNotes ?? this.qcImproveNotes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (importanceScore.present) {
      map['importance_score'] = Variable<int>(importanceScore.value);
    }
    if (urgencyScore.present) {
      map['urgency_score'] = Variable<int>(urgencyScore.value);
    }
    if (priorityCategory.present) {
      map['priority_category'] = Variable<String>(
        $TasksTableTable.$converterpriorityCategory.toSql(
          priorityCategory.value,
        ),
      );
    }
    if (currentStage.present) {
      map['current_stage'] = Variable<String>(
        $TasksTableTable.$convertercurrentStage.toSql(currentStage.value),
      );
    }
    if (durationValue.present) {
      map['duration_value'] = Variable<int>(durationValue.value);
    }
    if (durationUnit.present) {
      map['duration_unit'] = Variable<String>(
        $TasksTableTable.$converterdurationUnit.toSql(durationUnit.value),
      );
    }
    if (isBlocked.present) {
      map['is_blocked'] = Variable<bool>(isBlocked.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (autoTriggerType.present) {
      map['auto_trigger_type'] = Variable<String>(autoTriggerType.value);
    }
    if (autoInputSchema.present) {
      map['auto_input_schema'] = Variable<String>(autoInputSchema.value);
    }
    if (autoTriggerConditions.present) {
      map['auto_trigger_conditions'] = Variable<String>(
        autoTriggerConditions.value,
      );
    }
    if (autoExecutionEnvironment.present) {
      map['auto_execution_environment'] = Variable<String>(
        autoExecutionEnvironment.value,
      );
    }
    if (autoSandboxLogs.present) {
      map['auto_sandbox_logs'] = Variable<String>(autoSandboxLogs.value);
    }
    if (delegateDeliverableSpecs.present) {
      map['delegate_deliverable_specs'] = Variable<String>(
        delegateDeliverableSpecs.value,
      );
    }
    if (delegationType.present) {
      map['delegation_type'] = Variable<String>(
        $TasksTableTable.$converterdelegationTypen.toSql(delegationType.value),
      );
    }
    if (delegationAssignee.present) {
      map['delegation_assignee'] = Variable<String>(delegationAssignee.value);
    }
    if (delegationNotes.present) {
      map['delegation_notes'] = Variable<String>(delegationNotes.value);
    }
    if (delegatedAt.present) {
      map['delegated_at'] = Variable<DateTime>(delegatedAt.value);
    }
    if (isDelegationComplete.present) {
      map['is_delegation_complete'] = Variable<bool>(
        isDelegationComplete.value,
      );
    }
    if (delegationFeedback.present) {
      map['delegation_feedback'] = Variable<String>(delegationFeedback.value);
    }
    if (delegateLinkedNotes.present) {
      map['delegate_linked_notes'] = Variable<String>(
        delegateLinkedNotes.value,
      );
    }
    if (includeAttachedNotes.present) {
      map['include_attached_notes'] = Variable<bool>(
        includeAttachedNotes.value,
      );
    }
    if (delegateReviewDeadline.present) {
      map['delegate_review_deadline'] = Variable<DateTime>(
        delegateReviewDeadline.value,
      );
    }
    if (delegationEscalationLog.present) {
      map['delegation_escalation_log'] = Variable<String>(
        delegationEscalationLog.value,
      );
    }
    if (debriefNote.present) {
      map['debrief_note'] = Variable<String>(debriefNote.value);
    }
    if (aiAutomationBlueprint.present) {
      map['ai_automation_blueprint'] = Variable<String>(
        aiAutomationBlueprint.value,
      );
    }
    if (qcStatus.present) {
      map['qc_status'] = Variable<String>(qcStatus.value);
    }
    if (qcGoodNotes.present) {
      map['qc_good_notes'] = Variable<String>(qcGoodNotes.value);
    }
    if (qcLacksNotes.present) {
      map['qc_lacks_notes'] = Variable<String>(qcLacksNotes.value);
    }
    if (qcImproveNotes.present) {
      map['qc_improve_notes'] = Variable<String>(qcImproveNotes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('importanceScore: $importanceScore, ')
          ..write('urgencyScore: $urgencyScore, ')
          ..write('priorityCategory: $priorityCategory, ')
          ..write('currentStage: $currentStage, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('isBlocked: $isBlocked, ')
          ..write('createdAt: $createdAt, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('autoTriggerType: $autoTriggerType, ')
          ..write('autoInputSchema: $autoInputSchema, ')
          ..write('autoTriggerConditions: $autoTriggerConditions, ')
          ..write('autoExecutionEnvironment: $autoExecutionEnvironment, ')
          ..write('autoSandboxLogs: $autoSandboxLogs, ')
          ..write('delegateDeliverableSpecs: $delegateDeliverableSpecs, ')
          ..write('delegationType: $delegationType, ')
          ..write('delegationAssignee: $delegationAssignee, ')
          ..write('delegationNotes: $delegationNotes, ')
          ..write('delegatedAt: $delegatedAt, ')
          ..write('isDelegationComplete: $isDelegationComplete, ')
          ..write('delegationFeedback: $delegationFeedback, ')
          ..write('delegateLinkedNotes: $delegateLinkedNotes, ')
          ..write('includeAttachedNotes: $includeAttachedNotes, ')
          ..write('delegateReviewDeadline: $delegateReviewDeadline, ')
          ..write('delegationEscalationLog: $delegationEscalationLog, ')
          ..write('debriefNote: $debriefNote, ')
          ..write('aiAutomationBlueprint: $aiAutomationBlueprint, ')
          ..write('qcStatus: $qcStatus, ')
          ..write('qcGoodNotes: $qcGoodNotes, ')
          ..write('qcLacksNotes: $qcLacksNotes, ')
          ..write('qcImproveNotes: $qcImproveNotes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskSubtasksTableTable extends TaskSubtasksTable
    with TableInfo<$TaskSubtasksTableTable, TaskSubtasksTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskSubtasksTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationValueMeta = const VerificationMeta(
    'durationValue',
  );
  @override
  late final GeneratedColumn<int> durationValue = GeneratedColumn<int>(
    'duration_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DurationUnit, String>
  durationUnit = GeneratedColumn<String>(
    'duration_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: Constant(DurationUnit.minutes.name),
  ).withConverter<DurationUnit>($TaskSubtasksTableTable.$converterdurationUnit);
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone = GeneratedColumn<bool>(
    'is_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    title,
    durationValue,
    durationUnit,
    isDone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_subtasks_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskSubtasksTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('duration_value')) {
      context.handle(
        _durationValueMeta,
        durationValue.isAcceptableOrUnknown(
          data['duration_value']!,
          _durationValueMeta,
        ),
      );
    }
    if (data.containsKey('is_done')) {
      context.handle(
        _isDoneMeta,
        isDone.isAcceptableOrUnknown(data['is_done']!, _isDoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskSubtasksTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskSubtasksTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      durationValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_value'],
      )!,
      durationUnit: $TaskSubtasksTableTable.$converterdurationUnit.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}duration_unit'],
        )!,
      ),
      isDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_done'],
      )!,
    );
  }

  @override
  $TaskSubtasksTableTable createAlias(String alias) {
    return $TaskSubtasksTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DurationUnit, String, String>
  $converterdurationUnit = const EnumNameConverter<DurationUnit>(
    DurationUnit.values,
  );
}

class TaskSubtasksTableData extends DataClass
    implements Insertable<TaskSubtasksTableData> {
  final String id;
  final String taskId;
  final String title;
  final int durationValue;
  final DurationUnit durationUnit;
  final bool isDone;
  const TaskSubtasksTableData({
    required this.id,
    required this.taskId,
    required this.title,
    required this.durationValue,
    required this.durationUnit,
    required this.isDone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_id'] = Variable<String>(taskId);
    map['title'] = Variable<String>(title);
    map['duration_value'] = Variable<int>(durationValue);
    {
      map['duration_unit'] = Variable<String>(
        $TaskSubtasksTableTable.$converterdurationUnit.toSql(durationUnit),
      );
    }
    map['is_done'] = Variable<bool>(isDone);
    return map;
  }

  TaskSubtasksTableCompanion toCompanion(bool nullToAbsent) {
    return TaskSubtasksTableCompanion(
      id: Value(id),
      taskId: Value(taskId),
      title: Value(title),
      durationValue: Value(durationValue),
      durationUnit: Value(durationUnit),
      isDone: Value(isDone),
    );
  }

  factory TaskSubtasksTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskSubtasksTableData(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String>(json['taskId']),
      title: serializer.fromJson<String>(json['title']),
      durationValue: serializer.fromJson<int>(json['durationValue']),
      durationUnit: $TaskSubtasksTableTable.$converterdurationUnit.fromJson(
        serializer.fromJson<String>(json['durationUnit']),
      ),
      isDone: serializer.fromJson<bool>(json['isDone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String>(taskId),
      'title': serializer.toJson<String>(title),
      'durationValue': serializer.toJson<int>(durationValue),
      'durationUnit': serializer.toJson<String>(
        $TaskSubtasksTableTable.$converterdurationUnit.toJson(durationUnit),
      ),
      'isDone': serializer.toJson<bool>(isDone),
    };
  }

  TaskSubtasksTableData copyWith({
    String? id,
    String? taskId,
    String? title,
    int? durationValue,
    DurationUnit? durationUnit,
    bool? isDone,
  }) => TaskSubtasksTableData(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    title: title ?? this.title,
    durationValue: durationValue ?? this.durationValue,
    durationUnit: durationUnit ?? this.durationUnit,
    isDone: isDone ?? this.isDone,
  );
  TaskSubtasksTableData copyWithCompanion(TaskSubtasksTableCompanion data) {
    return TaskSubtasksTableData(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      title: data.title.present ? data.title.value : this.title,
      durationValue: data.durationValue.present
          ? data.durationValue.value
          : this.durationValue,
      durationUnit: data.durationUnit.present
          ? data.durationUnit.value
          : this.durationUnit,
      isDone: data.isDone.present ? data.isDone.value : this.isDone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskSubtasksTableData(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('isDone: $isDone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, taskId, title, durationValue, durationUnit, isDone);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskSubtasksTableData &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.title == this.title &&
          other.durationValue == this.durationValue &&
          other.durationUnit == this.durationUnit &&
          other.isDone == this.isDone);
}

class TaskSubtasksTableCompanion
    extends UpdateCompanion<TaskSubtasksTableData> {
  final Value<String> id;
  final Value<String> taskId;
  final Value<String> title;
  final Value<int> durationValue;
  final Value<DurationUnit> durationUnit;
  final Value<bool> isDone;
  final Value<int> rowid;
  const TaskSubtasksTableCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.title = const Value.absent(),
    this.durationValue = const Value.absent(),
    this.durationUnit = const Value.absent(),
    this.isDone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskSubtasksTableCompanion.insert({
    required String id,
    required String taskId,
    required String title,
    this.durationValue = const Value.absent(),
    this.durationUnit = const Value.absent(),
    this.isDone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskId = Value(taskId),
       title = Value(title);
  static Insertable<TaskSubtasksTableData> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<String>? title,
    Expression<int>? durationValue,
    Expression<String>? durationUnit,
    Expression<bool>? isDone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (title != null) 'title': title,
      if (durationValue != null) 'duration_value': durationValue,
      if (durationUnit != null) 'duration_unit': durationUnit,
      if (isDone != null) 'is_done': isDone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskSubtasksTableCompanion copyWith({
    Value<String>? id,
    Value<String>? taskId,
    Value<String>? title,
    Value<int>? durationValue,
    Value<DurationUnit>? durationUnit,
    Value<bool>? isDone,
    Value<int>? rowid,
  }) {
    return TaskSubtasksTableCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      title: title ?? this.title,
      durationValue: durationValue ?? this.durationValue,
      durationUnit: durationUnit ?? this.durationUnit,
      isDone: isDone ?? this.isDone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (durationValue.present) {
      map['duration_value'] = Variable<int>(durationValue.value);
    }
    if (durationUnit.present) {
      map['duration_unit'] = Variable<String>(
        $TaskSubtasksTableTable.$converterdurationUnit.toSql(
          durationUnit.value,
        ),
      );
    }
    if (isDone.present) {
      map['is_done'] = Variable<bool>(isDone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskSubtasksTableCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('durationValue: $durationValue, ')
          ..write('durationUnit: $durationUnit, ')
          ..write('isDone: $isDone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskChecklistsTableTable extends TaskChecklistsTable
    with TableInfo<$TaskChecklistsTableTable, TaskChecklistsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskChecklistsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isMandatoryMeta = const VerificationMeta(
    'isMandatory',
  );
  @override
  late final GeneratedColumn<bool> isMandatory = GeneratedColumn<bool>(
    'is_mandatory',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_mandatory" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    title,
    isCompleted,
    isMandatory,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_checklists_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskChecklistsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('is_mandatory')) {
      context.handle(
        _isMandatoryMeta,
        isMandatory.isAcceptableOrUnknown(
          data['is_mandatory']!,
          _isMandatoryMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaskChecklistsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskChecklistsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      isMandatory: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_mandatory'],
      )!,
    );
  }

  @override
  $TaskChecklistsTableTable createAlias(String alias) {
    return $TaskChecklistsTableTable(attachedDatabase, alias);
  }
}

class TaskChecklistsTableData extends DataClass
    implements Insertable<TaskChecklistsTableData> {
  final String id;
  final String taskId;
  final String title;
  final bool isCompleted;
  final bool isMandatory;
  const TaskChecklistsTableData({
    required this.id,
    required this.taskId,
    required this.title,
    required this.isCompleted,
    required this.isMandatory,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_id'] = Variable<String>(taskId);
    map['title'] = Variable<String>(title);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['is_mandatory'] = Variable<bool>(isMandatory);
    return map;
  }

  TaskChecklistsTableCompanion toCompanion(bool nullToAbsent) {
    return TaskChecklistsTableCompanion(
      id: Value(id),
      taskId: Value(taskId),
      title: Value(title),
      isCompleted: Value(isCompleted),
      isMandatory: Value(isMandatory),
    );
  }

  factory TaskChecklistsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskChecklistsTableData(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String>(json['taskId']),
      title: serializer.fromJson<String>(json['title']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      isMandatory: serializer.fromJson<bool>(json['isMandatory']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String>(taskId),
      'title': serializer.toJson<String>(title),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'isMandatory': serializer.toJson<bool>(isMandatory),
    };
  }

  TaskChecklistsTableData copyWith({
    String? id,
    String? taskId,
    String? title,
    bool? isCompleted,
    bool? isMandatory,
  }) => TaskChecklistsTableData(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    title: title ?? this.title,
    isCompleted: isCompleted ?? this.isCompleted,
    isMandatory: isMandatory ?? this.isMandatory,
  );
  TaskChecklistsTableData copyWithCompanion(TaskChecklistsTableCompanion data) {
    return TaskChecklistsTableData(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      title: data.title.present ? data.title.value : this.title,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      isMandatory: data.isMandatory.present
          ? data.isMandatory.value
          : this.isMandatory,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskChecklistsTableData(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('isMandatory: $isMandatory')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, taskId, title, isCompleted, isMandatory);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskChecklistsTableData &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.title == this.title &&
          other.isCompleted == this.isCompleted &&
          other.isMandatory == this.isMandatory);
}

class TaskChecklistsTableCompanion
    extends UpdateCompanion<TaskChecklistsTableData> {
  final Value<String> id;
  final Value<String> taskId;
  final Value<String> title;
  final Value<bool> isCompleted;
  final Value<bool> isMandatory;
  final Value<int> rowid;
  const TaskChecklistsTableCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.title = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.isMandatory = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskChecklistsTableCompanion.insert({
    required String id,
    required String taskId,
    required String title,
    this.isCompleted = const Value.absent(),
    this.isMandatory = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskId = Value(taskId),
       title = Value(title);
  static Insertable<TaskChecklistsTableData> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<String>? title,
    Expression<bool>? isCompleted,
    Expression<bool>? isMandatory,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (title != null) 'title': title,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (isMandatory != null) 'is_mandatory': isMandatory,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskChecklistsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? taskId,
    Value<String>? title,
    Value<bool>? isCompleted,
    Value<bool>? isMandatory,
    Value<int>? rowid,
  }) {
    return TaskChecklistsTableCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      isMandatory: isMandatory ?? this.isMandatory,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (isMandatory.present) {
      map['is_mandatory'] = Variable<bool>(isMandatory.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskChecklistsTableCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('isMandatory: $isMandatory, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FiveWhysRecordsTableTable extends FiveWhysRecordsTable
    with TableInfo<$FiveWhysRecordsTableTable, FiveWhysRecordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FiveWhysRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _triggerReasonMeta = const VerificationMeta(
    'triggerReason',
  );
  @override
  late final GeneratedColumn<String> triggerReason = GeneratedColumn<String>(
    'trigger_reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _why1Meta = const VerificationMeta('why1');
  @override
  late final GeneratedColumn<String> why1 = GeneratedColumn<String>(
    'why1',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _why2Meta = const VerificationMeta('why2');
  @override
  late final GeneratedColumn<String> why2 = GeneratedColumn<String>(
    'why2',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _why3Meta = const VerificationMeta('why3');
  @override
  late final GeneratedColumn<String> why3 = GeneratedColumn<String>(
    'why3',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _why4Meta = const VerificationMeta('why4');
  @override
  late final GeneratedColumn<String> why4 = GeneratedColumn<String>(
    'why4',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _why5Meta = const VerificationMeta('why5');
  @override
  late final GeneratedColumn<String> why5 = GeneratedColumn<String>(
    'why5',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RootCauseEnum, String>
  rootCauseCategory =
      GeneratedColumn<String>(
        'root_cause_category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RootCauseEnum>(
        $FiveWhysRecordsTableTable.$converterrootCauseCategory,
      );
  static const VerificationMeta _countermeasureMeta = const VerificationMeta(
    'countermeasure',
  );
  @override
  late final GeneratedColumn<String> countermeasure = GeneratedColumn<String>(
    'countermeasure',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    triggerReason,
    why1,
    why2,
    why3,
    why4,
    why5,
    rootCauseCategory,
    countermeasure,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'five_whys_records_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FiveWhysRecordsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('trigger_reason')) {
      context.handle(
        _triggerReasonMeta,
        triggerReason.isAcceptableOrUnknown(
          data['trigger_reason']!,
          _triggerReasonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_triggerReasonMeta);
    }
    if (data.containsKey('why1')) {
      context.handle(
        _why1Meta,
        why1.isAcceptableOrUnknown(data['why1']!, _why1Meta),
      );
    } else if (isInserting) {
      context.missing(_why1Meta);
    }
    if (data.containsKey('why2')) {
      context.handle(
        _why2Meta,
        why2.isAcceptableOrUnknown(data['why2']!, _why2Meta),
      );
    } else if (isInserting) {
      context.missing(_why2Meta);
    }
    if (data.containsKey('why3')) {
      context.handle(
        _why3Meta,
        why3.isAcceptableOrUnknown(data['why3']!, _why3Meta),
      );
    } else if (isInserting) {
      context.missing(_why3Meta);
    }
    if (data.containsKey('why4')) {
      context.handle(
        _why4Meta,
        why4.isAcceptableOrUnknown(data['why4']!, _why4Meta),
      );
    } else if (isInserting) {
      context.missing(_why4Meta);
    }
    if (data.containsKey('why5')) {
      context.handle(
        _why5Meta,
        why5.isAcceptableOrUnknown(data['why5']!, _why5Meta),
      );
    } else if (isInserting) {
      context.missing(_why5Meta);
    }
    if (data.containsKey('countermeasure')) {
      context.handle(
        _countermeasureMeta,
        countermeasure.isAcceptableOrUnknown(
          data['countermeasure']!,
          _countermeasureMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countermeasureMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FiveWhysRecordsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FiveWhysRecordsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      triggerReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_reason'],
      )!,
      why1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}why1'],
      )!,
      why2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}why2'],
      )!,
      why3: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}why3'],
      )!,
      why4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}why4'],
      )!,
      why5: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}why5'],
      )!,
      rootCauseCategory: $FiveWhysRecordsTableTable.$converterrootCauseCategory
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}root_cause_category'],
            )!,
          ),
      countermeasure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}countermeasure'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FiveWhysRecordsTableTable createAlias(String alias) {
    return $FiveWhysRecordsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RootCauseEnum, String, String>
  $converterrootCauseCategory = const EnumNameConverter<RootCauseEnum>(
    RootCauseEnum.values,
  );
}

class FiveWhysRecordsTableData extends DataClass
    implements Insertable<FiveWhysRecordsTableData> {
  final String id;
  final String taskId;
  final String triggerReason;
  final String why1;
  final String why2;
  final String why3;
  final String why4;
  final String why5;
  final RootCauseEnum rootCauseCategory;
  final String countermeasure;
  final DateTime createdAt;
  const FiveWhysRecordsTableData({
    required this.id,
    required this.taskId,
    required this.triggerReason,
    required this.why1,
    required this.why2,
    required this.why3,
    required this.why4,
    required this.why5,
    required this.rootCauseCategory,
    required this.countermeasure,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_id'] = Variable<String>(taskId);
    map['trigger_reason'] = Variable<String>(triggerReason);
    map['why1'] = Variable<String>(why1);
    map['why2'] = Variable<String>(why2);
    map['why3'] = Variable<String>(why3);
    map['why4'] = Variable<String>(why4);
    map['why5'] = Variable<String>(why5);
    {
      map['root_cause_category'] = Variable<String>(
        $FiveWhysRecordsTableTable.$converterrootCauseCategory.toSql(
          rootCauseCategory,
        ),
      );
    }
    map['countermeasure'] = Variable<String>(countermeasure);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FiveWhysRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return FiveWhysRecordsTableCompanion(
      id: Value(id),
      taskId: Value(taskId),
      triggerReason: Value(triggerReason),
      why1: Value(why1),
      why2: Value(why2),
      why3: Value(why3),
      why4: Value(why4),
      why5: Value(why5),
      rootCauseCategory: Value(rootCauseCategory),
      countermeasure: Value(countermeasure),
      createdAt: Value(createdAt),
    );
  }

  factory FiveWhysRecordsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FiveWhysRecordsTableData(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String>(json['taskId']),
      triggerReason: serializer.fromJson<String>(json['triggerReason']),
      why1: serializer.fromJson<String>(json['why1']),
      why2: serializer.fromJson<String>(json['why2']),
      why3: serializer.fromJson<String>(json['why3']),
      why4: serializer.fromJson<String>(json['why4']),
      why5: serializer.fromJson<String>(json['why5']),
      rootCauseCategory: $FiveWhysRecordsTableTable.$converterrootCauseCategory
          .fromJson(serializer.fromJson<String>(json['rootCauseCategory'])),
      countermeasure: serializer.fromJson<String>(json['countermeasure']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String>(taskId),
      'triggerReason': serializer.toJson<String>(triggerReason),
      'why1': serializer.toJson<String>(why1),
      'why2': serializer.toJson<String>(why2),
      'why3': serializer.toJson<String>(why3),
      'why4': serializer.toJson<String>(why4),
      'why5': serializer.toJson<String>(why5),
      'rootCauseCategory': serializer.toJson<String>(
        $FiveWhysRecordsTableTable.$converterrootCauseCategory.toJson(
          rootCauseCategory,
        ),
      ),
      'countermeasure': serializer.toJson<String>(countermeasure),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FiveWhysRecordsTableData copyWith({
    String? id,
    String? taskId,
    String? triggerReason,
    String? why1,
    String? why2,
    String? why3,
    String? why4,
    String? why5,
    RootCauseEnum? rootCauseCategory,
    String? countermeasure,
    DateTime? createdAt,
  }) => FiveWhysRecordsTableData(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    triggerReason: triggerReason ?? this.triggerReason,
    why1: why1 ?? this.why1,
    why2: why2 ?? this.why2,
    why3: why3 ?? this.why3,
    why4: why4 ?? this.why4,
    why5: why5 ?? this.why5,
    rootCauseCategory: rootCauseCategory ?? this.rootCauseCategory,
    countermeasure: countermeasure ?? this.countermeasure,
    createdAt: createdAt ?? this.createdAt,
  );
  FiveWhysRecordsTableData copyWithCompanion(
    FiveWhysRecordsTableCompanion data,
  ) {
    return FiveWhysRecordsTableData(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      triggerReason: data.triggerReason.present
          ? data.triggerReason.value
          : this.triggerReason,
      why1: data.why1.present ? data.why1.value : this.why1,
      why2: data.why2.present ? data.why2.value : this.why2,
      why3: data.why3.present ? data.why3.value : this.why3,
      why4: data.why4.present ? data.why4.value : this.why4,
      why5: data.why5.present ? data.why5.value : this.why5,
      rootCauseCategory: data.rootCauseCategory.present
          ? data.rootCauseCategory.value
          : this.rootCauseCategory,
      countermeasure: data.countermeasure.present
          ? data.countermeasure.value
          : this.countermeasure,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FiveWhysRecordsTableData(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('triggerReason: $triggerReason, ')
          ..write('why1: $why1, ')
          ..write('why2: $why2, ')
          ..write('why3: $why3, ')
          ..write('why4: $why4, ')
          ..write('why5: $why5, ')
          ..write('rootCauseCategory: $rootCauseCategory, ')
          ..write('countermeasure: $countermeasure, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskId,
    triggerReason,
    why1,
    why2,
    why3,
    why4,
    why5,
    rootCauseCategory,
    countermeasure,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FiveWhysRecordsTableData &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.triggerReason == this.triggerReason &&
          other.why1 == this.why1 &&
          other.why2 == this.why2 &&
          other.why3 == this.why3 &&
          other.why4 == this.why4 &&
          other.why5 == this.why5 &&
          other.rootCauseCategory == this.rootCauseCategory &&
          other.countermeasure == this.countermeasure &&
          other.createdAt == this.createdAt);
}

class FiveWhysRecordsTableCompanion
    extends UpdateCompanion<FiveWhysRecordsTableData> {
  final Value<String> id;
  final Value<String> taskId;
  final Value<String> triggerReason;
  final Value<String> why1;
  final Value<String> why2;
  final Value<String> why3;
  final Value<String> why4;
  final Value<String> why5;
  final Value<RootCauseEnum> rootCauseCategory;
  final Value<String> countermeasure;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FiveWhysRecordsTableCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.triggerReason = const Value.absent(),
    this.why1 = const Value.absent(),
    this.why2 = const Value.absent(),
    this.why3 = const Value.absent(),
    this.why4 = const Value.absent(),
    this.why5 = const Value.absent(),
    this.rootCauseCategory = const Value.absent(),
    this.countermeasure = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FiveWhysRecordsTableCompanion.insert({
    required String id,
    required String taskId,
    required String triggerReason,
    required String why1,
    required String why2,
    required String why3,
    required String why4,
    required String why5,
    required RootCauseEnum rootCauseCategory,
    required String countermeasure,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskId = Value(taskId),
       triggerReason = Value(triggerReason),
       why1 = Value(why1),
       why2 = Value(why2),
       why3 = Value(why3),
       why4 = Value(why4),
       why5 = Value(why5),
       rootCauseCategory = Value(rootCauseCategory),
       countermeasure = Value(countermeasure);
  static Insertable<FiveWhysRecordsTableData> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<String>? triggerReason,
    Expression<String>? why1,
    Expression<String>? why2,
    Expression<String>? why3,
    Expression<String>? why4,
    Expression<String>? why5,
    Expression<String>? rootCauseCategory,
    Expression<String>? countermeasure,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (triggerReason != null) 'trigger_reason': triggerReason,
      if (why1 != null) 'why1': why1,
      if (why2 != null) 'why2': why2,
      if (why3 != null) 'why3': why3,
      if (why4 != null) 'why4': why4,
      if (why5 != null) 'why5': why5,
      if (rootCauseCategory != null) 'root_cause_category': rootCauseCategory,
      if (countermeasure != null) 'countermeasure': countermeasure,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FiveWhysRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? taskId,
    Value<String>? triggerReason,
    Value<String>? why1,
    Value<String>? why2,
    Value<String>? why3,
    Value<String>? why4,
    Value<String>? why5,
    Value<RootCauseEnum>? rootCauseCategory,
    Value<String>? countermeasure,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FiveWhysRecordsTableCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      triggerReason: triggerReason ?? this.triggerReason,
      why1: why1 ?? this.why1,
      why2: why2 ?? this.why2,
      why3: why3 ?? this.why3,
      why4: why4 ?? this.why4,
      why5: why5 ?? this.why5,
      rootCauseCategory: rootCauseCategory ?? this.rootCauseCategory,
      countermeasure: countermeasure ?? this.countermeasure,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (triggerReason.present) {
      map['trigger_reason'] = Variable<String>(triggerReason.value);
    }
    if (why1.present) {
      map['why1'] = Variable<String>(why1.value);
    }
    if (why2.present) {
      map['why2'] = Variable<String>(why2.value);
    }
    if (why3.present) {
      map['why3'] = Variable<String>(why3.value);
    }
    if (why4.present) {
      map['why4'] = Variable<String>(why4.value);
    }
    if (why5.present) {
      map['why5'] = Variable<String>(why5.value);
    }
    if (rootCauseCategory.present) {
      map['root_cause_category'] = Variable<String>(
        $FiveWhysRecordsTableTable.$converterrootCauseCategory.toSql(
          rootCauseCategory.value,
        ),
      );
    }
    if (countermeasure.present) {
      map['countermeasure'] = Variable<String>(countermeasure.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FiveWhysRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('triggerReason: $triggerReason, ')
          ..write('why1: $why1, ')
          ..write('why2: $why2, ')
          ..write('why3: $why3, ')
          ..write('why4: $why4, ')
          ..write('why5: $why5, ')
          ..write('rootCauseCategory: $rootCauseCategory, ')
          ..write('countermeasure: $countermeasure, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NotesTableTable extends NotesTable
    with TableInfo<$NotesTableTable, NotesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NotesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 255,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<NoteType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<NoteType>($NotesTableTable.$convertertype);
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _extraMetadataMeta = const VerificationMeta(
    'extraMetadata',
  );
  @override
  late final GeneratedColumn<String> extraMetadata = GeneratedColumn<String>(
    'extra_metadata',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    payload,
    extraMetadata,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'notes_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<NotesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('extra_metadata')) {
      context.handle(
        _extraMetadataMeta,
        extraMetadata.isAcceptableOrUnknown(
          data['extra_metadata']!,
          _extraMetadataMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NotesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NotesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: $NotesTableTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      extraMetadata: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra_metadata'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NotesTableTable createAlias(String alias) {
    return $NotesTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<NoteType, String, String> $convertertype =
      const EnumNameConverter<NoteType>(NoteType.values);
}

class NotesTableData extends DataClass implements Insertable<NotesTableData> {
  final String id;
  final String title;
  final NoteType type;
  final String payload;
  final String? extraMetadata;
  final DateTime createdAt;
  final DateTime updatedAt;
  const NotesTableData({
    required this.id,
    required this.title,
    required this.type,
    required this.payload,
    this.extraMetadata,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    {
      map['type'] = Variable<String>(
        $NotesTableTable.$convertertype.toSql(type),
      );
    }
    map['payload'] = Variable<String>(payload);
    if (!nullToAbsent || extraMetadata != null) {
      map['extra_metadata'] = Variable<String>(extraMetadata);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NotesTableCompanion toCompanion(bool nullToAbsent) {
    return NotesTableCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      payload: Value(payload),
      extraMetadata: extraMetadata == null && nullToAbsent
          ? const Value.absent()
          : Value(extraMetadata),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory NotesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NotesTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: $NotesTableTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      payload: serializer.fromJson<String>(json['payload']),
      extraMetadata: serializer.fromJson<String?>(json['extraMetadata']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<String>(
        $NotesTableTable.$convertertype.toJson(type),
      ),
      'payload': serializer.toJson<String>(payload),
      'extraMetadata': serializer.toJson<String?>(extraMetadata),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NotesTableData copyWith({
    String? id,
    String? title,
    NoteType? type,
    String? payload,
    Value<String?> extraMetadata = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => NotesTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    payload: payload ?? this.payload,
    extraMetadata: extraMetadata.present
        ? extraMetadata.value
        : this.extraMetadata,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NotesTableData copyWithCompanion(NotesTableCompanion data) {
    return NotesTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      payload: data.payload.present ? data.payload.value : this.payload,
      extraMetadata: data.extraMetadata.present
          ? data.extraMetadata.value
          : this.extraMetadata,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NotesTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('payload: $payload, ')
          ..write('extraMetadata: $extraMetadata, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    payload,
    extraMetadata,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NotesTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.payload == this.payload &&
          other.extraMetadata == this.extraMetadata &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class NotesTableCompanion extends UpdateCompanion<NotesTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<NoteType> type;
  final Value<String> payload;
  final Value<String?> extraMetadata;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NotesTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.payload = const Value.absent(),
    this.extraMetadata = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NotesTableCompanion.insert({
    required String id,
    required String title,
    required NoteType type,
    required String payload,
    this.extraMetadata = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       type = Value(type),
       payload = Value(payload);
  static Insertable<NotesTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? type,
    Expression<String>? payload,
    Expression<String>? extraMetadata,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (payload != null) 'payload': payload,
      if (extraMetadata != null) 'extra_metadata': extraMetadata,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NotesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<NoteType>? type,
    Value<String>? payload,
    Value<String?>? extraMetadata,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NotesTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      payload: payload ?? this.payload,
      extraMetadata: extraMetadata ?? this.extraMetadata,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $NotesTableTable.$convertertype.toSql(type.value),
      );
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (extraMetadata.present) {
      map['extra_metadata'] = Variable<String>(extraMetadata.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NotesTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('payload: $payload, ')
          ..write('extraMetadata: $extraMetadata, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskNotesTableTable extends TaskNotesTable
    with TableInfo<$TaskNotesTableTable, TaskNotesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskNotesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES tasks_table(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
    'note_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES notes_table(id) ON DELETE CASCADE',
  );
  @override
  List<GeneratedColumn> get $columns => [taskId, noteId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'task_notes_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaskNotesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(
        _noteIdMeta,
        noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_noteIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {taskId, noteId};
  @override
  TaskNotesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskNotesTableData(
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      noteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note_id'],
      )!,
    );
  }

  @override
  $TaskNotesTableTable createAlias(String alias) {
    return $TaskNotesTableTable(attachedDatabase, alias);
  }
}

class TaskNotesTableData extends DataClass
    implements Insertable<TaskNotesTableData> {
  final String taskId;
  final String noteId;
  const TaskNotesTableData({required this.taskId, required this.noteId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['task_id'] = Variable<String>(taskId);
    map['note_id'] = Variable<String>(noteId);
    return map;
  }

  TaskNotesTableCompanion toCompanion(bool nullToAbsent) {
    return TaskNotesTableCompanion(
      taskId: Value(taskId),
      noteId: Value(noteId),
    );
  }

  factory TaskNotesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskNotesTableData(
      taskId: serializer.fromJson<String>(json['taskId']),
      noteId: serializer.fromJson<String>(json['noteId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'taskId': serializer.toJson<String>(taskId),
      'noteId': serializer.toJson<String>(noteId),
    };
  }

  TaskNotesTableData copyWith({String? taskId, String? noteId}) =>
      TaskNotesTableData(
        taskId: taskId ?? this.taskId,
        noteId: noteId ?? this.noteId,
      );
  TaskNotesTableData copyWithCompanion(TaskNotesTableCompanion data) {
    return TaskNotesTableData(
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaskNotesTableData(')
          ..write('taskId: $taskId, ')
          ..write('noteId: $noteId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(taskId, noteId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskNotesTableData &&
          other.taskId == this.taskId &&
          other.noteId == this.noteId);
}

class TaskNotesTableCompanion extends UpdateCompanion<TaskNotesTableData> {
  final Value<String> taskId;
  final Value<String> noteId;
  final Value<int> rowid;
  const TaskNotesTableCompanion({
    this.taskId = const Value.absent(),
    this.noteId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskNotesTableCompanion.insert({
    required String taskId,
    required String noteId,
    this.rowid = const Value.absent(),
  }) : taskId = Value(taskId),
       noteId = Value(noteId);
  static Insertable<TaskNotesTableData> custom({
    Expression<String>? taskId,
    Expression<String>? noteId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (taskId != null) 'task_id': taskId,
      if (noteId != null) 'note_id': noteId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskNotesTableCompanion copyWith({
    Value<String>? taskId,
    Value<String>? noteId,
    Value<int>? rowid,
  }) {
    return TaskNotesTableCompanion(
      taskId: taskId ?? this.taskId,
      noteId: noteId ?? this.noteId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskNotesTableCompanion(')
          ..write('taskId: $taskId, ')
          ..write('noteId: $noteId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TasksTableTable tasksTable = $TasksTableTable(this);
  late final $TaskSubtasksTableTable taskSubtasksTable =
      $TaskSubtasksTableTable(this);
  late final $TaskChecklistsTableTable taskChecklistsTable =
      $TaskChecklistsTableTable(this);
  late final $FiveWhysRecordsTableTable fiveWhysRecordsTable =
      $FiveWhysRecordsTableTable(this);
  late final $NotesTableTable notesTable = $NotesTableTable(this);
  late final $TaskNotesTableTable taskNotesTable = $TaskNotesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tasksTable,
    taskSubtasksTable,
    taskChecklistsTable,
    fiveWhysRecordsTable,
    notesTable,
    taskNotesTable,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tasks_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_subtasks_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tasks_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_checklists_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tasks_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('five_whys_records_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tasks_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_notes_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'notes_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('task_notes_table', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$TasksTableTableCreateCompanionBuilder =
    TasksTableCompanion Function({
      required String id,
      required String title,
      Value<String> description,
      required int importanceScore,
      required int urgencyScore,
      required PriorityEnum priorityCategory,
      Value<StageEnum> currentStage,
      Value<int> durationValue,
      Value<DurationUnit> durationUnit,
      Value<bool> isBlocked,
      Value<DateTime> createdAt,
      Value<DateTime?> scheduledAt,
      Value<String?> autoTriggerType,
      Value<String?> autoInputSchema,
      Value<String?> autoTriggerConditions,
      Value<String?> autoExecutionEnvironment,
      Value<String?> autoSandboxLogs,
      Value<String?> delegateDeliverableSpecs,
      Value<DelegationType?> delegationType,
      Value<String?> delegationAssignee,
      Value<String?> delegationNotes,
      Value<DateTime?> delegatedAt,
      Value<bool> isDelegationComplete,
      Value<String?> delegationFeedback,
      Value<String?> delegateLinkedNotes,
      Value<bool> includeAttachedNotes,
      Value<DateTime?> delegateReviewDeadline,
      Value<String?> delegationEscalationLog,
      Value<String?> debriefNote,
      Value<String?> aiAutomationBlueprint,
      Value<String?> qcStatus,
      Value<String?> qcGoodNotes,
      Value<String?> qcLacksNotes,
      Value<String?> qcImproveNotes,
      Value<int> rowid,
    });
typedef $$TasksTableTableUpdateCompanionBuilder =
    TasksTableCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> description,
      Value<int> importanceScore,
      Value<int> urgencyScore,
      Value<PriorityEnum> priorityCategory,
      Value<StageEnum> currentStage,
      Value<int> durationValue,
      Value<DurationUnit> durationUnit,
      Value<bool> isBlocked,
      Value<DateTime> createdAt,
      Value<DateTime?> scheduledAt,
      Value<String?> autoTriggerType,
      Value<String?> autoInputSchema,
      Value<String?> autoTriggerConditions,
      Value<String?> autoExecutionEnvironment,
      Value<String?> autoSandboxLogs,
      Value<String?> delegateDeliverableSpecs,
      Value<DelegationType?> delegationType,
      Value<String?> delegationAssignee,
      Value<String?> delegationNotes,
      Value<DateTime?> delegatedAt,
      Value<bool> isDelegationComplete,
      Value<String?> delegationFeedback,
      Value<String?> delegateLinkedNotes,
      Value<bool> includeAttachedNotes,
      Value<DateTime?> delegateReviewDeadline,
      Value<String?> delegationEscalationLog,
      Value<String?> debriefNote,
      Value<String?> aiAutomationBlueprint,
      Value<String?> qcStatus,
      Value<String?> qcGoodNotes,
      Value<String?> qcLacksNotes,
      Value<String?> qcImproveNotes,
      Value<int> rowid,
    });

final class $$TasksTableTableReferences
    extends BaseReferences<_$AppDatabase, $TasksTableTable, TasksTableData> {
  $$TasksTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TaskSubtasksTableTable,
    List<TaskSubtasksTableData>
  >
  _taskSubtasksTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.taskSubtasksTable,
        aliasName: $_aliasNameGenerator(
          db.tasksTable.id,
          db.taskSubtasksTable.taskId,
        ),
      );

  $$TaskSubtasksTableTableProcessedTableManager get taskSubtasksTableRefs {
    final manager = $$TaskSubtasksTableTableTableManager(
      $_db,
      $_db.taskSubtasksTable,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _taskSubtasksTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $TaskChecklistsTableTable,
    List<TaskChecklistsTableData>
  >
  _taskChecklistsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.taskChecklistsTable,
        aliasName: $_aliasNameGenerator(
          db.tasksTable.id,
          db.taskChecklistsTable.taskId,
        ),
      );

  $$TaskChecklistsTableTableProcessedTableManager get taskChecklistsTableRefs {
    final manager = $$TaskChecklistsTableTableTableManager(
      $_db,
      $_db.taskChecklistsTable,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _taskChecklistsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $FiveWhysRecordsTableTable,
    List<FiveWhysRecordsTableData>
  >
  _fiveWhysRecordsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.fiveWhysRecordsTable,
        aliasName: $_aliasNameGenerator(
          db.tasksTable.id,
          db.fiveWhysRecordsTable.taskId,
        ),
      );

  $$FiveWhysRecordsTableTableProcessedTableManager
  get fiveWhysRecordsTableRefs {
    final manager = $$FiveWhysRecordsTableTableTableManager(
      $_db,
      $_db.fiveWhysRecordsTable,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _fiveWhysRecordsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TaskNotesTableTable, List<TaskNotesTableData>>
  _taskNotesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.taskNotesTable,
    aliasName: $_aliasNameGenerator(db.tasksTable.id, db.taskNotesTable.taskId),
  );

  $$TaskNotesTableTableProcessedTableManager get taskNotesTableRefs {
    final manager = $$TaskNotesTableTableTableManager(
      $_db,
      $_db.taskNotesTable,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskNotesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TasksTableTableFilterComposer
    extends Composer<_$AppDatabase, $TasksTableTable> {
  $$TasksTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importanceScore => $composableBuilder(
    column: $table.importanceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urgencyScore => $composableBuilder(
    column: $table.urgencyScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PriorityEnum, PriorityEnum, String>
  get priorityCategory => $composableBuilder(
    column: $table.priorityCategory,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<StageEnum, StageEnum, String>
  get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DurationUnit, DurationUnit, String>
  get durationUnit => $composableBuilder(
    column: $table.durationUnit,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoTriggerType => $composableBuilder(
    column: $table.autoTriggerType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoInputSchema => $composableBuilder(
    column: $table.autoInputSchema,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoTriggerConditions => $composableBuilder(
    column: $table.autoTriggerConditions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoExecutionEnvironment => $composableBuilder(
    column: $table.autoExecutionEnvironment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoSandboxLogs => $composableBuilder(
    column: $table.autoSandboxLogs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delegateDeliverableSpecs => $composableBuilder(
    column: $table.delegateDeliverableSpecs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DelegationType?, DelegationType, String>
  get delegationType => $composableBuilder(
    column: $table.delegationType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get delegationAssignee => $composableBuilder(
    column: $table.delegationAssignee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delegationNotes => $composableBuilder(
    column: $table.delegationNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get delegatedAt => $composableBuilder(
    column: $table.delegatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDelegationComplete => $composableBuilder(
    column: $table.isDelegationComplete,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delegationFeedback => $composableBuilder(
    column: $table.delegationFeedback,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delegateLinkedNotes => $composableBuilder(
    column: $table.delegateLinkedNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get includeAttachedNotes => $composableBuilder(
    column: $table.includeAttachedNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get delegateReviewDeadline => $composableBuilder(
    column: $table.delegateReviewDeadline,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get delegationEscalationLog => $composableBuilder(
    column: $table.delegationEscalationLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get debriefNote => $composableBuilder(
    column: $table.debriefNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiAutomationBlueprint => $composableBuilder(
    column: $table.aiAutomationBlueprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qcStatus => $composableBuilder(
    column: $table.qcStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qcGoodNotes => $composableBuilder(
    column: $table.qcGoodNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qcLacksNotes => $composableBuilder(
    column: $table.qcLacksNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qcImproveNotes => $composableBuilder(
    column: $table.qcImproveNotes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> taskSubtasksTableRefs(
    Expression<bool> Function($$TaskSubtasksTableTableFilterComposer f) f,
  ) {
    final $$TaskSubtasksTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskSubtasksTable,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskSubtasksTableTableFilterComposer(
            $db: $db,
            $table: $db.taskSubtasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> taskChecklistsTableRefs(
    Expression<bool> Function($$TaskChecklistsTableTableFilterComposer f) f,
  ) {
    final $$TaskChecklistsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskChecklistsTable,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskChecklistsTableTableFilterComposer(
            $db: $db,
            $table: $db.taskChecklistsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fiveWhysRecordsTableRefs(
    Expression<bool> Function($$FiveWhysRecordsTableTableFilterComposer f) f,
  ) {
    final $$FiveWhysRecordsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fiveWhysRecordsTable,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FiveWhysRecordsTableTableFilterComposer(
            $db: $db,
            $table: $db.fiveWhysRecordsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> taskNotesTableRefs(
    Expression<bool> Function($$TaskNotesTableTableFilterComposer f) f,
  ) {
    final $$TaskNotesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskNotesTable,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskNotesTableTableFilterComposer(
            $db: $db,
            $table: $db.taskNotesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TasksTableTable> {
  $$TasksTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importanceScore => $composableBuilder(
    column: $table.importanceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urgencyScore => $composableBuilder(
    column: $table.urgencyScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priorityCategory => $composableBuilder(
    column: $table.priorityCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currentStage => $composableBuilder(
    column: $table.currentStage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get durationUnit => $composableBuilder(
    column: $table.durationUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBlocked => $composableBuilder(
    column: $table.isBlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoTriggerType => $composableBuilder(
    column: $table.autoTriggerType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoInputSchema => $composableBuilder(
    column: $table.autoInputSchema,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoTriggerConditions => $composableBuilder(
    column: $table.autoTriggerConditions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoExecutionEnvironment => $composableBuilder(
    column: $table.autoExecutionEnvironment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoSandboxLogs => $composableBuilder(
    column: $table.autoSandboxLogs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegateDeliverableSpecs => $composableBuilder(
    column: $table.delegateDeliverableSpecs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegationType => $composableBuilder(
    column: $table.delegationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegationAssignee => $composableBuilder(
    column: $table.delegationAssignee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegationNotes => $composableBuilder(
    column: $table.delegationNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get delegatedAt => $composableBuilder(
    column: $table.delegatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDelegationComplete => $composableBuilder(
    column: $table.isDelegationComplete,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegationFeedback => $composableBuilder(
    column: $table.delegationFeedback,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegateLinkedNotes => $composableBuilder(
    column: $table.delegateLinkedNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get includeAttachedNotes => $composableBuilder(
    column: $table.includeAttachedNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get delegateReviewDeadline => $composableBuilder(
    column: $table.delegateReviewDeadline,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get delegationEscalationLog => $composableBuilder(
    column: $table.delegationEscalationLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get debriefNote => $composableBuilder(
    column: $table.debriefNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiAutomationBlueprint => $composableBuilder(
    column: $table.aiAutomationBlueprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qcStatus => $composableBuilder(
    column: $table.qcStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qcGoodNotes => $composableBuilder(
    column: $table.qcGoodNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qcLacksNotes => $composableBuilder(
    column: $table.qcLacksNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qcImproveNotes => $composableBuilder(
    column: $table.qcImproveNotes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TasksTableTable> {
  $$TasksTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get importanceScore => $composableBuilder(
    column: $table.importanceScore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get urgencyScore => $composableBuilder(
    column: $table.urgencyScore,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PriorityEnum, String> get priorityCategory =>
      $composableBuilder(
        column: $table.priorityCategory,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<StageEnum, String> get currentStage =>
      $composableBuilder(
        column: $table.currentStage,
        builder: (column) => column,
      );

  GeneratedColumn<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DurationUnit, String> get durationUnit =>
      $composableBuilder(
        column: $table.durationUnit,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isBlocked =>
      $composableBuilder(column: $table.isBlocked, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
    column: $table.scheduledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoTriggerType => $composableBuilder(
    column: $table.autoTriggerType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoInputSchema => $composableBuilder(
    column: $table.autoInputSchema,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoTriggerConditions => $composableBuilder(
    column: $table.autoTriggerConditions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoExecutionEnvironment => $composableBuilder(
    column: $table.autoExecutionEnvironment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoSandboxLogs => $composableBuilder(
    column: $table.autoSandboxLogs,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegateDeliverableSpecs => $composableBuilder(
    column: $table.delegateDeliverableSpecs,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DelegationType?, String>
  get delegationType => $composableBuilder(
    column: $table.delegationType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegationAssignee => $composableBuilder(
    column: $table.delegationAssignee,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegationNotes => $composableBuilder(
    column: $table.delegationNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get delegatedAt => $composableBuilder(
    column: $table.delegatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDelegationComplete => $composableBuilder(
    column: $table.isDelegationComplete,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegationFeedback => $composableBuilder(
    column: $table.delegationFeedback,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegateLinkedNotes => $composableBuilder(
    column: $table.delegateLinkedNotes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get includeAttachedNotes => $composableBuilder(
    column: $table.includeAttachedNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get delegateReviewDeadline => $composableBuilder(
    column: $table.delegateReviewDeadline,
    builder: (column) => column,
  );

  GeneratedColumn<String> get delegationEscalationLog => $composableBuilder(
    column: $table.delegationEscalationLog,
    builder: (column) => column,
  );

  GeneratedColumn<String> get debriefNote => $composableBuilder(
    column: $table.debriefNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aiAutomationBlueprint => $composableBuilder(
    column: $table.aiAutomationBlueprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qcStatus =>
      $composableBuilder(column: $table.qcStatus, builder: (column) => column);

  GeneratedColumn<String> get qcGoodNotes => $composableBuilder(
    column: $table.qcGoodNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qcLacksNotes => $composableBuilder(
    column: $table.qcLacksNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qcImproveNotes => $composableBuilder(
    column: $table.qcImproveNotes,
    builder: (column) => column,
  );

  Expression<T> taskSubtasksTableRefs<T extends Object>(
    Expression<T> Function($$TaskSubtasksTableTableAnnotationComposer a) f,
  ) {
    final $$TaskSubtasksTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.taskSubtasksTable,
          getReferencedColumn: (t) => t.taskId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TaskSubtasksTableTableAnnotationComposer(
                $db: $db,
                $table: $db.taskSubtasksTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> taskChecklistsTableRefs<T extends Object>(
    Expression<T> Function($$TaskChecklistsTableTableAnnotationComposer a) f,
  ) {
    final $$TaskChecklistsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.taskChecklistsTable,
          getReferencedColumn: (t) => t.taskId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TaskChecklistsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.taskChecklistsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> fiveWhysRecordsTableRefs<T extends Object>(
    Expression<T> Function($$FiveWhysRecordsTableTableAnnotationComposer a) f,
  ) {
    final $$FiveWhysRecordsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.fiveWhysRecordsTable,
          getReferencedColumn: (t) => t.taskId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$FiveWhysRecordsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.fiveWhysRecordsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> taskNotesTableRefs<T extends Object>(
    Expression<T> Function($$TaskNotesTableTableAnnotationComposer a) f,
  ) {
    final $$TaskNotesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskNotesTable,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskNotesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.taskNotesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTableTable,
          TasksTableData,
          $$TasksTableTableFilterComposer,
          $$TasksTableTableOrderingComposer,
          $$TasksTableTableAnnotationComposer,
          $$TasksTableTableCreateCompanionBuilder,
          $$TasksTableTableUpdateCompanionBuilder,
          (TasksTableData, $$TasksTableTableReferences),
          TasksTableData,
          PrefetchHooks Function({
            bool taskSubtasksTableRefs,
            bool taskChecklistsTableRefs,
            bool fiveWhysRecordsTableRefs,
            bool taskNotesTableRefs,
          })
        > {
  $$TasksTableTableTableManager(_$AppDatabase db, $TasksTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TasksTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TasksTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TasksTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> importanceScore = const Value.absent(),
                Value<int> urgencyScore = const Value.absent(),
                Value<PriorityEnum> priorityCategory = const Value.absent(),
                Value<StageEnum> currentStage = const Value.absent(),
                Value<int> durationValue = const Value.absent(),
                Value<DurationUnit> durationUnit = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> scheduledAt = const Value.absent(),
                Value<String?> autoTriggerType = const Value.absent(),
                Value<String?> autoInputSchema = const Value.absent(),
                Value<String?> autoTriggerConditions = const Value.absent(),
                Value<String?> autoExecutionEnvironment = const Value.absent(),
                Value<String?> autoSandboxLogs = const Value.absent(),
                Value<String?> delegateDeliverableSpecs = const Value.absent(),
                Value<DelegationType?> delegationType = const Value.absent(),
                Value<String?> delegationAssignee = const Value.absent(),
                Value<String?> delegationNotes = const Value.absent(),
                Value<DateTime?> delegatedAt = const Value.absent(),
                Value<bool> isDelegationComplete = const Value.absent(),
                Value<String?> delegationFeedback = const Value.absent(),
                Value<String?> delegateLinkedNotes = const Value.absent(),
                Value<bool> includeAttachedNotes = const Value.absent(),
                Value<DateTime?> delegateReviewDeadline = const Value.absent(),
                Value<String?> delegationEscalationLog = const Value.absent(),
                Value<String?> debriefNote = const Value.absent(),
                Value<String?> aiAutomationBlueprint = const Value.absent(),
                Value<String?> qcStatus = const Value.absent(),
                Value<String?> qcGoodNotes = const Value.absent(),
                Value<String?> qcLacksNotes = const Value.absent(),
                Value<String?> qcImproveNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksTableCompanion(
                id: id,
                title: title,
                description: description,
                importanceScore: importanceScore,
                urgencyScore: urgencyScore,
                priorityCategory: priorityCategory,
                currentStage: currentStage,
                durationValue: durationValue,
                durationUnit: durationUnit,
                isBlocked: isBlocked,
                createdAt: createdAt,
                scheduledAt: scheduledAt,
                autoTriggerType: autoTriggerType,
                autoInputSchema: autoInputSchema,
                autoTriggerConditions: autoTriggerConditions,
                autoExecutionEnvironment: autoExecutionEnvironment,
                autoSandboxLogs: autoSandboxLogs,
                delegateDeliverableSpecs: delegateDeliverableSpecs,
                delegationType: delegationType,
                delegationAssignee: delegationAssignee,
                delegationNotes: delegationNotes,
                delegatedAt: delegatedAt,
                isDelegationComplete: isDelegationComplete,
                delegationFeedback: delegationFeedback,
                delegateLinkedNotes: delegateLinkedNotes,
                includeAttachedNotes: includeAttachedNotes,
                delegateReviewDeadline: delegateReviewDeadline,
                delegationEscalationLog: delegationEscalationLog,
                debriefNote: debriefNote,
                aiAutomationBlueprint: aiAutomationBlueprint,
                qcStatus: qcStatus,
                qcGoodNotes: qcGoodNotes,
                qcLacksNotes: qcLacksNotes,
                qcImproveNotes: qcImproveNotes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> description = const Value.absent(),
                required int importanceScore,
                required int urgencyScore,
                required PriorityEnum priorityCategory,
                Value<StageEnum> currentStage = const Value.absent(),
                Value<int> durationValue = const Value.absent(),
                Value<DurationUnit> durationUnit = const Value.absent(),
                Value<bool> isBlocked = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> scheduledAt = const Value.absent(),
                Value<String?> autoTriggerType = const Value.absent(),
                Value<String?> autoInputSchema = const Value.absent(),
                Value<String?> autoTriggerConditions = const Value.absent(),
                Value<String?> autoExecutionEnvironment = const Value.absent(),
                Value<String?> autoSandboxLogs = const Value.absent(),
                Value<String?> delegateDeliverableSpecs = const Value.absent(),
                Value<DelegationType?> delegationType = const Value.absent(),
                Value<String?> delegationAssignee = const Value.absent(),
                Value<String?> delegationNotes = const Value.absent(),
                Value<DateTime?> delegatedAt = const Value.absent(),
                Value<bool> isDelegationComplete = const Value.absent(),
                Value<String?> delegationFeedback = const Value.absent(),
                Value<String?> delegateLinkedNotes = const Value.absent(),
                Value<bool> includeAttachedNotes = const Value.absent(),
                Value<DateTime?> delegateReviewDeadline = const Value.absent(),
                Value<String?> delegationEscalationLog = const Value.absent(),
                Value<String?> debriefNote = const Value.absent(),
                Value<String?> aiAutomationBlueprint = const Value.absent(),
                Value<String?> qcStatus = const Value.absent(),
                Value<String?> qcGoodNotes = const Value.absent(),
                Value<String?> qcLacksNotes = const Value.absent(),
                Value<String?> qcImproveNotes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksTableCompanion.insert(
                id: id,
                title: title,
                description: description,
                importanceScore: importanceScore,
                urgencyScore: urgencyScore,
                priorityCategory: priorityCategory,
                currentStage: currentStage,
                durationValue: durationValue,
                durationUnit: durationUnit,
                isBlocked: isBlocked,
                createdAt: createdAt,
                scheduledAt: scheduledAt,
                autoTriggerType: autoTriggerType,
                autoInputSchema: autoInputSchema,
                autoTriggerConditions: autoTriggerConditions,
                autoExecutionEnvironment: autoExecutionEnvironment,
                autoSandboxLogs: autoSandboxLogs,
                delegateDeliverableSpecs: delegateDeliverableSpecs,
                delegationType: delegationType,
                delegationAssignee: delegationAssignee,
                delegationNotes: delegationNotes,
                delegatedAt: delegatedAt,
                isDelegationComplete: isDelegationComplete,
                delegationFeedback: delegationFeedback,
                delegateLinkedNotes: delegateLinkedNotes,
                includeAttachedNotes: includeAttachedNotes,
                delegateReviewDeadline: delegateReviewDeadline,
                delegationEscalationLog: delegationEscalationLog,
                debriefNote: debriefNote,
                aiAutomationBlueprint: aiAutomationBlueprint,
                qcStatus: qcStatus,
                qcGoodNotes: qcGoodNotes,
                qcLacksNotes: qcLacksNotes,
                qcImproveNotes: qcImproveNotes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TasksTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                taskSubtasksTableRefs = false,
                taskChecklistsTableRefs = false,
                fiveWhysRecordsTableRefs = false,
                taskNotesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (taskSubtasksTableRefs) db.taskSubtasksTable,
                    if (taskChecklistsTableRefs) db.taskChecklistsTable,
                    if (fiveWhysRecordsTableRefs) db.fiveWhysRecordsTable,
                    if (taskNotesTableRefs) db.taskNotesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (taskSubtasksTableRefs)
                        await $_getPrefetchedData<
                          TasksTableData,
                          $TasksTableTable,
                          TaskSubtasksTableData
                        >(
                          currentTable: table,
                          referencedTable: $$TasksTableTableReferences
                              ._taskSubtasksTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TasksTableTableReferences(
                                db,
                                table,
                                p0,
                              ).taskSubtasksTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.taskId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (taskChecklistsTableRefs)
                        await $_getPrefetchedData<
                          TasksTableData,
                          $TasksTableTable,
                          TaskChecklistsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$TasksTableTableReferences
                              ._taskChecklistsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TasksTableTableReferences(
                                db,
                                table,
                                p0,
                              ).taskChecklistsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.taskId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (fiveWhysRecordsTableRefs)
                        await $_getPrefetchedData<
                          TasksTableData,
                          $TasksTableTable,
                          FiveWhysRecordsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$TasksTableTableReferences
                              ._fiveWhysRecordsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TasksTableTableReferences(
                                db,
                                table,
                                p0,
                              ).fiveWhysRecordsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.taskId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (taskNotesTableRefs)
                        await $_getPrefetchedData<
                          TasksTableData,
                          $TasksTableTable,
                          TaskNotesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$TasksTableTableReferences
                              ._taskNotesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TasksTableTableReferences(
                                db,
                                table,
                                p0,
                              ).taskNotesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.taskId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TasksTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTableTable,
      TasksTableData,
      $$TasksTableTableFilterComposer,
      $$TasksTableTableOrderingComposer,
      $$TasksTableTableAnnotationComposer,
      $$TasksTableTableCreateCompanionBuilder,
      $$TasksTableTableUpdateCompanionBuilder,
      (TasksTableData, $$TasksTableTableReferences),
      TasksTableData,
      PrefetchHooks Function({
        bool taskSubtasksTableRefs,
        bool taskChecklistsTableRefs,
        bool fiveWhysRecordsTableRefs,
        bool taskNotesTableRefs,
      })
    >;
typedef $$TaskSubtasksTableTableCreateCompanionBuilder =
    TaskSubtasksTableCompanion Function({
      required String id,
      required String taskId,
      required String title,
      Value<int> durationValue,
      Value<DurationUnit> durationUnit,
      Value<bool> isDone,
      Value<int> rowid,
    });
typedef $$TaskSubtasksTableTableUpdateCompanionBuilder =
    TaskSubtasksTableCompanion Function({
      Value<String> id,
      Value<String> taskId,
      Value<String> title,
      Value<int> durationValue,
      Value<DurationUnit> durationUnit,
      Value<bool> isDone,
      Value<int> rowid,
    });

final class $$TaskSubtasksTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TaskSubtasksTableTable,
          TaskSubtasksTableData
        > {
  $$TaskSubtasksTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TasksTableTable _taskIdTable(_$AppDatabase db) =>
      db.tasksTable.createAlias(
        $_aliasNameGenerator(db.taskSubtasksTable.taskId, db.tasksTable.id),
      );

  $$TasksTableTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<String>('task_id')!;

    final manager = $$TasksTableTableTableManager(
      $_db,
      $_db.tasksTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TaskSubtasksTableTableFilterComposer
    extends Composer<_$AppDatabase, $TaskSubtasksTableTable> {
  $$TaskSubtasksTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DurationUnit, DurationUnit, String>
  get durationUnit => $composableBuilder(
    column: $table.durationUnit,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableTableFilterComposer get taskId {
    final $$TasksTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableFilterComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskSubtasksTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskSubtasksTableTable> {
  $$TaskSubtasksTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get durationUnit => $composableBuilder(
    column: $table.durationUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDone => $composableBuilder(
    column: $table.isDone,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableTableOrderingComposer get taskId {
    final $$TasksTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableOrderingComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskSubtasksTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskSubtasksTableTable> {
  $$TaskSubtasksTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get durationValue => $composableBuilder(
    column: $table.durationValue,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DurationUnit, String> get durationUnit =>
      $composableBuilder(
        column: $table.durationUnit,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isDone =>
      $composableBuilder(column: $table.isDone, builder: (column) => column);

  $$TasksTableTableAnnotationComposer get taskId {
    final $$TasksTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableAnnotationComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskSubtasksTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskSubtasksTableTable,
          TaskSubtasksTableData,
          $$TaskSubtasksTableTableFilterComposer,
          $$TaskSubtasksTableTableOrderingComposer,
          $$TaskSubtasksTableTableAnnotationComposer,
          $$TaskSubtasksTableTableCreateCompanionBuilder,
          $$TaskSubtasksTableTableUpdateCompanionBuilder,
          (TaskSubtasksTableData, $$TaskSubtasksTableTableReferences),
          TaskSubtasksTableData,
          PrefetchHooks Function({bool taskId})
        > {
  $$TaskSubtasksTableTableTableManager(
    _$AppDatabase db,
    $TaskSubtasksTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskSubtasksTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskSubtasksTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskSubtasksTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> durationValue = const Value.absent(),
                Value<DurationUnit> durationUnit = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskSubtasksTableCompanion(
                id: id,
                taskId: taskId,
                title: title,
                durationValue: durationValue,
                durationUnit: durationUnit,
                isDone: isDone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskId,
                required String title,
                Value<int> durationValue = const Value.absent(),
                Value<DurationUnit> durationUnit = const Value.absent(),
                Value<bool> isDone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskSubtasksTableCompanion.insert(
                id: id,
                taskId: taskId,
                title: title,
                durationValue: durationValue,
                durationUnit: durationUnit,
                isDone: isDone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TaskSubtasksTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (taskId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.taskId,
                                referencedTable:
                                    $$TaskSubtasksTableTableReferences
                                        ._taskIdTable(db),
                                referencedColumn:
                                    $$TaskSubtasksTableTableReferences
                                        ._taskIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TaskSubtasksTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskSubtasksTableTable,
      TaskSubtasksTableData,
      $$TaskSubtasksTableTableFilterComposer,
      $$TaskSubtasksTableTableOrderingComposer,
      $$TaskSubtasksTableTableAnnotationComposer,
      $$TaskSubtasksTableTableCreateCompanionBuilder,
      $$TaskSubtasksTableTableUpdateCompanionBuilder,
      (TaskSubtasksTableData, $$TaskSubtasksTableTableReferences),
      TaskSubtasksTableData,
      PrefetchHooks Function({bool taskId})
    >;
typedef $$TaskChecklistsTableTableCreateCompanionBuilder =
    TaskChecklistsTableCompanion Function({
      required String id,
      required String taskId,
      required String title,
      Value<bool> isCompleted,
      Value<bool> isMandatory,
      Value<int> rowid,
    });
typedef $$TaskChecklistsTableTableUpdateCompanionBuilder =
    TaskChecklistsTableCompanion Function({
      Value<String> id,
      Value<String> taskId,
      Value<String> title,
      Value<bool> isCompleted,
      Value<bool> isMandatory,
      Value<int> rowid,
    });

final class $$TaskChecklistsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TaskChecklistsTableTable,
          TaskChecklistsTableData
        > {
  $$TaskChecklistsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TasksTableTable _taskIdTable(_$AppDatabase db) =>
      db.tasksTable.createAlias(
        $_aliasNameGenerator(db.taskChecklistsTable.taskId, db.tasksTable.id),
      );

  $$TasksTableTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<String>('task_id')!;

    final manager = $$TasksTableTableTableManager(
      $_db,
      $_db.tasksTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TaskChecklistsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TaskChecklistsTableTable> {
  $$TaskChecklistsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isMandatory => $composableBuilder(
    column: $table.isMandatory,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableTableFilterComposer get taskId {
    final $$TasksTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableFilterComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskChecklistsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskChecklistsTableTable> {
  $$TaskChecklistsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isMandatory => $composableBuilder(
    column: $table.isMandatory,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableTableOrderingComposer get taskId {
    final $$TasksTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableOrderingComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskChecklistsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskChecklistsTableTable> {
  $$TaskChecklistsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isMandatory => $composableBuilder(
    column: $table.isMandatory,
    builder: (column) => column,
  );

  $$TasksTableTableAnnotationComposer get taskId {
    final $$TasksTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableAnnotationComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskChecklistsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskChecklistsTableTable,
          TaskChecklistsTableData,
          $$TaskChecklistsTableTableFilterComposer,
          $$TaskChecklistsTableTableOrderingComposer,
          $$TaskChecklistsTableTableAnnotationComposer,
          $$TaskChecklistsTableTableCreateCompanionBuilder,
          $$TaskChecklistsTableTableUpdateCompanionBuilder,
          (TaskChecklistsTableData, $$TaskChecklistsTableTableReferences),
          TaskChecklistsTableData,
          PrefetchHooks Function({bool taskId})
        > {
  $$TaskChecklistsTableTableTableManager(
    _$AppDatabase db,
    $TaskChecklistsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskChecklistsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskChecklistsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TaskChecklistsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> isMandatory = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskChecklistsTableCompanion(
                id: id,
                taskId: taskId,
                title: title,
                isCompleted: isCompleted,
                isMandatory: isMandatory,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskId,
                required String title,
                Value<bool> isCompleted = const Value.absent(),
                Value<bool> isMandatory = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskChecklistsTableCompanion.insert(
                id: id,
                taskId: taskId,
                title: title,
                isCompleted: isCompleted,
                isMandatory: isMandatory,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TaskChecklistsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (taskId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.taskId,
                                referencedTable:
                                    $$TaskChecklistsTableTableReferences
                                        ._taskIdTable(db),
                                referencedColumn:
                                    $$TaskChecklistsTableTableReferences
                                        ._taskIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TaskChecklistsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskChecklistsTableTable,
      TaskChecklistsTableData,
      $$TaskChecklistsTableTableFilterComposer,
      $$TaskChecklistsTableTableOrderingComposer,
      $$TaskChecklistsTableTableAnnotationComposer,
      $$TaskChecklistsTableTableCreateCompanionBuilder,
      $$TaskChecklistsTableTableUpdateCompanionBuilder,
      (TaskChecklistsTableData, $$TaskChecklistsTableTableReferences),
      TaskChecklistsTableData,
      PrefetchHooks Function({bool taskId})
    >;
typedef $$FiveWhysRecordsTableTableCreateCompanionBuilder =
    FiveWhysRecordsTableCompanion Function({
      required String id,
      required String taskId,
      required String triggerReason,
      required String why1,
      required String why2,
      required String why3,
      required String why4,
      required String why5,
      required RootCauseEnum rootCauseCategory,
      required String countermeasure,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$FiveWhysRecordsTableTableUpdateCompanionBuilder =
    FiveWhysRecordsTableCompanion Function({
      Value<String> id,
      Value<String> taskId,
      Value<String> triggerReason,
      Value<String> why1,
      Value<String> why2,
      Value<String> why3,
      Value<String> why4,
      Value<String> why5,
      Value<RootCauseEnum> rootCauseCategory,
      Value<String> countermeasure,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$FiveWhysRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $FiveWhysRecordsTableTable,
          FiveWhysRecordsTableData
        > {
  $$FiveWhysRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TasksTableTable _taskIdTable(_$AppDatabase db) =>
      db.tasksTable.createAlias(
        $_aliasNameGenerator(db.fiveWhysRecordsTable.taskId, db.tasksTable.id),
      );

  $$TasksTableTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<String>('task_id')!;

    final manager = $$TasksTableTableTableManager(
      $_db,
      $_db.tasksTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FiveWhysRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FiveWhysRecordsTableTable> {
  $$FiveWhysRecordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggerReason => $composableBuilder(
    column: $table.triggerReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get why1 => $composableBuilder(
    column: $table.why1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get why2 => $composableBuilder(
    column: $table.why2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get why3 => $composableBuilder(
    column: $table.why3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get why4 => $composableBuilder(
    column: $table.why4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get why5 => $composableBuilder(
    column: $table.why5,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RootCauseEnum, RootCauseEnum, String>
  get rootCauseCategory => $composableBuilder(
    column: $table.rootCauseCategory,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get countermeasure => $composableBuilder(
    column: $table.countermeasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableTableFilterComposer get taskId {
    final $$TasksTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableFilterComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FiveWhysRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FiveWhysRecordsTableTable> {
  $$FiveWhysRecordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerReason => $composableBuilder(
    column: $table.triggerReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get why1 => $composableBuilder(
    column: $table.why1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get why2 => $composableBuilder(
    column: $table.why2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get why3 => $composableBuilder(
    column: $table.why3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get why4 => $composableBuilder(
    column: $table.why4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get why5 => $composableBuilder(
    column: $table.why5,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rootCauseCategory => $composableBuilder(
    column: $table.rootCauseCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countermeasure => $composableBuilder(
    column: $table.countermeasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableTableOrderingComposer get taskId {
    final $$TasksTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableOrderingComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FiveWhysRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FiveWhysRecordsTableTable> {
  $$FiveWhysRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get triggerReason => $composableBuilder(
    column: $table.triggerReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get why1 =>
      $composableBuilder(column: $table.why1, builder: (column) => column);

  GeneratedColumn<String> get why2 =>
      $composableBuilder(column: $table.why2, builder: (column) => column);

  GeneratedColumn<String> get why3 =>
      $composableBuilder(column: $table.why3, builder: (column) => column);

  GeneratedColumn<String> get why4 =>
      $composableBuilder(column: $table.why4, builder: (column) => column);

  GeneratedColumn<String> get why5 =>
      $composableBuilder(column: $table.why5, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RootCauseEnum, String>
  get rootCauseCategory => $composableBuilder(
    column: $table.rootCauseCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get countermeasure => $composableBuilder(
    column: $table.countermeasure,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TasksTableTableAnnotationComposer get taskId {
    final $$TasksTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableAnnotationComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FiveWhysRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FiveWhysRecordsTableTable,
          FiveWhysRecordsTableData,
          $$FiveWhysRecordsTableTableFilterComposer,
          $$FiveWhysRecordsTableTableOrderingComposer,
          $$FiveWhysRecordsTableTableAnnotationComposer,
          $$FiveWhysRecordsTableTableCreateCompanionBuilder,
          $$FiveWhysRecordsTableTableUpdateCompanionBuilder,
          (FiveWhysRecordsTableData, $$FiveWhysRecordsTableTableReferences),
          FiveWhysRecordsTableData,
          PrefetchHooks Function({bool taskId})
        > {
  $$FiveWhysRecordsTableTableTableManager(
    _$AppDatabase db,
    $FiveWhysRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FiveWhysRecordsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FiveWhysRecordsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$FiveWhysRecordsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> triggerReason = const Value.absent(),
                Value<String> why1 = const Value.absent(),
                Value<String> why2 = const Value.absent(),
                Value<String> why3 = const Value.absent(),
                Value<String> why4 = const Value.absent(),
                Value<String> why5 = const Value.absent(),
                Value<RootCauseEnum> rootCauseCategory = const Value.absent(),
                Value<String> countermeasure = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FiveWhysRecordsTableCompanion(
                id: id,
                taskId: taskId,
                triggerReason: triggerReason,
                why1: why1,
                why2: why2,
                why3: why3,
                why4: why4,
                why5: why5,
                rootCauseCategory: rootCauseCategory,
                countermeasure: countermeasure,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskId,
                required String triggerReason,
                required String why1,
                required String why2,
                required String why3,
                required String why4,
                required String why5,
                required RootCauseEnum rootCauseCategory,
                required String countermeasure,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FiveWhysRecordsTableCompanion.insert(
                id: id,
                taskId: taskId,
                triggerReason: triggerReason,
                why1: why1,
                why2: why2,
                why3: why3,
                why4: why4,
                why5: why5,
                rootCauseCategory: rootCauseCategory,
                countermeasure: countermeasure,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FiveWhysRecordsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (taskId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.taskId,
                                referencedTable:
                                    $$FiveWhysRecordsTableTableReferences
                                        ._taskIdTable(db),
                                referencedColumn:
                                    $$FiveWhysRecordsTableTableReferences
                                        ._taskIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FiveWhysRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FiveWhysRecordsTableTable,
      FiveWhysRecordsTableData,
      $$FiveWhysRecordsTableTableFilterComposer,
      $$FiveWhysRecordsTableTableOrderingComposer,
      $$FiveWhysRecordsTableTableAnnotationComposer,
      $$FiveWhysRecordsTableTableCreateCompanionBuilder,
      $$FiveWhysRecordsTableTableUpdateCompanionBuilder,
      (FiveWhysRecordsTableData, $$FiveWhysRecordsTableTableReferences),
      FiveWhysRecordsTableData,
      PrefetchHooks Function({bool taskId})
    >;
typedef $$NotesTableTableCreateCompanionBuilder =
    NotesTableCompanion Function({
      required String id,
      required String title,
      required NoteType type,
      required String payload,
      Value<String?> extraMetadata,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$NotesTableTableUpdateCompanionBuilder =
    NotesTableCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<NoteType> type,
      Value<String> payload,
      Value<String?> extraMetadata,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$NotesTableTableReferences
    extends BaseReferences<_$AppDatabase, $NotesTableTable, NotesTableData> {
  $$NotesTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TaskNotesTableTable, List<TaskNotesTableData>>
  _taskNotesTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.taskNotesTable,
    aliasName: $_aliasNameGenerator(db.notesTable.id, db.taskNotesTable.noteId),
  );

  $$TaskNotesTableTableProcessedTableManager get taskNotesTableRefs {
    final manager = $$TaskNotesTableTableTableManager(
      $_db,
      $_db.taskNotesTable,
    ).filter((f) => f.noteId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_taskNotesTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$NotesTableTableFilterComposer
    extends Composer<_$AppDatabase, $NotesTableTable> {
  $$NotesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<NoteType, NoteType, String> get type =>
      $composableBuilder(
        column: $table.type,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extraMetadata => $composableBuilder(
    column: $table.extraMetadata,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> taskNotesTableRefs(
    Expression<bool> Function($$TaskNotesTableTableFilterComposer f) f,
  ) {
    final $$TaskNotesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskNotesTable,
      getReferencedColumn: (t) => t.noteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskNotesTableTableFilterComposer(
            $db: $db,
            $table: $db.taskNotesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NotesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NotesTableTable> {
  $$NotesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extraMetadata => $composableBuilder(
    column: $table.extraMetadata,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NotesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NotesTableTable> {
  $$NotesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<NoteType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<String> get extraMetadata => $composableBuilder(
    column: $table.extraMetadata,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> taskNotesTableRefs<T extends Object>(
    Expression<T> Function($$TaskNotesTableTableAnnotationComposer a) f,
  ) {
    final $$TaskNotesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.taskNotesTable,
      getReferencedColumn: (t) => t.noteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TaskNotesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.taskNotesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$NotesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NotesTableTable,
          NotesTableData,
          $$NotesTableTableFilterComposer,
          $$NotesTableTableOrderingComposer,
          $$NotesTableTableAnnotationComposer,
          $$NotesTableTableCreateCompanionBuilder,
          $$NotesTableTableUpdateCompanionBuilder,
          (NotesTableData, $$NotesTableTableReferences),
          NotesTableData,
          PrefetchHooks Function({bool taskNotesTableRefs})
        > {
  $$NotesTableTableTableManager(_$AppDatabase db, $NotesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NotesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NotesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NotesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<NoteType> type = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<String?> extraMetadata = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotesTableCompanion(
                id: id,
                title: title,
                type: type,
                payload: payload,
                extraMetadata: extraMetadata,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required NoteType type,
                required String payload,
                Value<String?> extraMetadata = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NotesTableCompanion.insert(
                id: id,
                title: title,
                type: type,
                payload: payload,
                extraMetadata: extraMetadata,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$NotesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskNotesTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (taskNotesTableRefs) db.taskNotesTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (taskNotesTableRefs)
                    await $_getPrefetchedData<
                      NotesTableData,
                      $NotesTableTable,
                      TaskNotesTableData
                    >(
                      currentTable: table,
                      referencedTable: $$NotesTableTableReferences
                          ._taskNotesTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$NotesTableTableReferences(
                            db,
                            table,
                            p0,
                          ).taskNotesTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.noteId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$NotesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NotesTableTable,
      NotesTableData,
      $$NotesTableTableFilterComposer,
      $$NotesTableTableOrderingComposer,
      $$NotesTableTableAnnotationComposer,
      $$NotesTableTableCreateCompanionBuilder,
      $$NotesTableTableUpdateCompanionBuilder,
      (NotesTableData, $$NotesTableTableReferences),
      NotesTableData,
      PrefetchHooks Function({bool taskNotesTableRefs})
    >;
typedef $$TaskNotesTableTableCreateCompanionBuilder =
    TaskNotesTableCompanion Function({
      required String taskId,
      required String noteId,
      Value<int> rowid,
    });
typedef $$TaskNotesTableTableUpdateCompanionBuilder =
    TaskNotesTableCompanion Function({
      Value<String> taskId,
      Value<String> noteId,
      Value<int> rowid,
    });

final class $$TaskNotesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TaskNotesTableTable,
          TaskNotesTableData
        > {
  $$TaskNotesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TasksTableTable _taskIdTable(_$AppDatabase db) =>
      db.tasksTable.createAlias(
        $_aliasNameGenerator(db.taskNotesTable.taskId, db.tasksTable.id),
      );

  $$TasksTableTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<String>('task_id')!;

    final manager = $$TasksTableTableTableManager(
      $_db,
      $_db.tasksTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $NotesTableTable _noteIdTable(_$AppDatabase db) =>
      db.notesTable.createAlias(
        $_aliasNameGenerator(db.taskNotesTable.noteId, db.notesTable.id),
      );

  $$NotesTableTableProcessedTableManager get noteId {
    final $_column = $_itemColumn<String>('note_id')!;

    final manager = $$NotesTableTableTableManager(
      $_db,
      $_db.notesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_noteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TaskNotesTableTableFilterComposer
    extends Composer<_$AppDatabase, $TaskNotesTableTable> {
  $$TaskNotesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TasksTableTableFilterComposer get taskId {
    final $$TasksTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableFilterComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NotesTableTableFilterComposer get noteId {
    final $$NotesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.noteId,
      referencedTable: $db.notesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotesTableTableFilterComposer(
            $db: $db,
            $table: $db.notesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskNotesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TaskNotesTableTable> {
  $$TaskNotesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TasksTableTableOrderingComposer get taskId {
    final $$TasksTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableOrderingComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NotesTableTableOrderingComposer get noteId {
    final $$NotesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.noteId,
      referencedTable: $db.notesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotesTableTableOrderingComposer(
            $db: $db,
            $table: $db.notesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskNotesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaskNotesTableTable> {
  $$TaskNotesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$TasksTableTableAnnotationComposer get taskId {
    final $$TasksTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasksTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableTableAnnotationComposer(
            $db: $db,
            $table: $db.tasksTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$NotesTableTableAnnotationComposer get noteId {
    final $$NotesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.noteId,
      referencedTable: $db.notesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$NotesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.notesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TaskNotesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaskNotesTableTable,
          TaskNotesTableData,
          $$TaskNotesTableTableFilterComposer,
          $$TaskNotesTableTableOrderingComposer,
          $$TaskNotesTableTableAnnotationComposer,
          $$TaskNotesTableTableCreateCompanionBuilder,
          $$TaskNotesTableTableUpdateCompanionBuilder,
          (TaskNotesTableData, $$TaskNotesTableTableReferences),
          TaskNotesTableData,
          PrefetchHooks Function({bool taskId, bool noteId})
        > {
  $$TaskNotesTableTableTableManager(
    _$AppDatabase db,
    $TaskNotesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaskNotesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaskNotesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaskNotesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> taskId = const Value.absent(),
                Value<String> noteId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TaskNotesTableCompanion(
                taskId: taskId,
                noteId: noteId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String taskId,
                required String noteId,
                Value<int> rowid = const Value.absent(),
              }) => TaskNotesTableCompanion.insert(
                taskId: taskId,
                noteId: noteId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TaskNotesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false, noteId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (taskId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.taskId,
                                referencedTable: $$TaskNotesTableTableReferences
                                    ._taskIdTable(db),
                                referencedColumn:
                                    $$TaskNotesTableTableReferences
                                        ._taskIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (noteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.noteId,
                                referencedTable: $$TaskNotesTableTableReferences
                                    ._noteIdTable(db),
                                referencedColumn:
                                    $$TaskNotesTableTableReferences
                                        ._noteIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TaskNotesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaskNotesTableTable,
      TaskNotesTableData,
      $$TaskNotesTableTableFilterComposer,
      $$TaskNotesTableTableOrderingComposer,
      $$TaskNotesTableTableAnnotationComposer,
      $$TaskNotesTableTableCreateCompanionBuilder,
      $$TaskNotesTableTableUpdateCompanionBuilder,
      (TaskNotesTableData, $$TaskNotesTableTableReferences),
      TaskNotesTableData,
      PrefetchHooks Function({bool taskId, bool noteId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TasksTableTableTableManager get tasksTable =>
      $$TasksTableTableTableManager(_db, _db.tasksTable);
  $$TaskSubtasksTableTableTableManager get taskSubtasksTable =>
      $$TaskSubtasksTableTableTableManager(_db, _db.taskSubtasksTable);
  $$TaskChecklistsTableTableTableManager get taskChecklistsTable =>
      $$TaskChecklistsTableTableTableManager(_db, _db.taskChecklistsTable);
  $$FiveWhysRecordsTableTableTableManager get fiveWhysRecordsTable =>
      $$FiveWhysRecordsTableTableTableManager(_db, _db.fiveWhysRecordsTable);
  $$NotesTableTableTableManager get notesTable =>
      $$NotesTableTableTableManager(_db, _db.notesTable);
  $$TaskNotesTableTableTableManager get taskNotesTable =>
      $$TaskNotesTableTableTableManager(_db, _db.taskNotesTable);
}
