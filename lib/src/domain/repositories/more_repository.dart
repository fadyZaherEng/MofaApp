import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/data/sources/remote/mofa/more/request/request_handle_form_approval.dart';
import 'package:mofa/src/data/sources/remote/mofa/more/request/request_task_update.dart';
import 'package:mofa/src/data/sources/remote/mofa/more/request/request_update_tasks.dart';
import 'package:mofa/src/domain/entities/home/challenges.dart';
import 'package:mofa/src/domain/entities/home/deliverables.dart';
import 'package:mofa/src/domain/entities/home/form_approval.dart';
import 'package:mofa/src/domain/entities/home/milstones.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/entities/home/risks.dart';
import 'package:mofa/src/domain/entities/home/stratgy.dart';
import 'package:mofa/src/domain/entities/home/task.dart';
import 'package:mofa/src/domain/entities/home/task_enum.dart';
import 'package:mofa/src/domain/entities/home/task_update_approval.dart';

abstract class MoreRepository {
  Future<DataState<List<Challenges>>> getIssues({
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<Risks>>> getRisks({
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<TaskBoardEnum>>> getTaskboardStatus();

  Future<DataState<List<TaskBoardEnum>>> getTaskboardPriority();

  Future<DataState<Challenges>> getIssueInfo({
    required String id,
  });

  Future<DataState<Risks>> getRiskInfo({
    required String id,
  });

  Future<DataState<List<Project>>> getInitiatives({
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<Task>>> getTasks({
    required int pageSize,
    required int skip,
  });

  Future<DataState<Task>> getTaskInfo({
    required String id,
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<Deliverbles>>> getDeliverables({
    required int pageSize,
    required int skip,
  });

  Future<DataState<Deliverbles>> getDeliverableInfo({
    required String id,
  });

  Future<DataState<List<ProjectMilstones>>> getProjectMilestones({
    required String projectId,
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<FormApproval>>> getFormsApprovals({
    required int pageSize,
    required int skip,
  });

  Future<DataState<List<TaskUpdateApproval>>> getTaskUpdatesApprovals({
    required int pageSize,
    required int skip,
  });

  Future<DataState<String>> handleFormsApprovals({
    required RequestHandleFormApproval request,
  });

  Future<DataState<String>> handleTaskUpdates({
    required RequestTaskUpdate request,
    required String actionType,
  });

  Future<DataState<List<Strategy>>> getStrategies({
    required bool isMonitoringAndExecution,
    required int pageSize,
    required int skip,
  });

  Future<DataState<Strategy>> getStrategyInfo({
    required String id,
  });

  Future<DataState<dynamic>> getTaskUpdates({
    required RequestUpdateTasks requestUpdateTasks,
  });
}
