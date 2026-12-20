import '../database/app_database.dart';

class HydratedTask {
  final TasksTableData task;
  final List<TaskSubtasksTableData> subtasks;
  final List<TaskChecklistsTableData> checklist;
  final FiveWhysRecordsTableData? rca;

  HydratedTask({
    required this.task,
    required this.subtasks,
    required this.checklist,
    this.rca,
  });

  int get unlockedStageIndex {
    switch (task.currentStage) {
      case StageEnum.prioritize:
        return 0;
      case StageEnum.plan:
        return 1;
      case StageEnum.prepare:
        return 2;
      case StageEnum.perform:
        return 3;
      case StageEnum.perfect:
      case StageEnum.finished:
        return 4;
      case StageEnum.eliminated:
        return 0;
    }
  }

  int get totalMinutes {
    switch (task.durationUnit) {
      case DurationUnit.minutes:
        return task.durationValue;
      case DurationUnit.hours:
        return task.durationValue * 60;
      case DurationUnit.days:
        return task.durationValue * 1440;
    }
  }
}