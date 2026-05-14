// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_tasks.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemoteTasks _$RemoteTasksFromJson(Map<String, dynamic> json) => RemoteTasks(
      id: json['id'] as String? ?? "",
      name: json['name'] as String? ?? "",
      project: json['project'] == null
          ? const RemoteProjectName()
          : RemoteProjectName.fromJson(json['project'] as Map<String, dynamic>),
      taskOwnerStr: json['taskOwnerStr'] as String? ?? "",
      startDate: json['startDate'] as String? ?? "",
      endDate: json['endDate'] as String? ?? "",
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      percentDone: (json['percentDone'] as num?)?.toInt() ?? 0,
      baselineStartDate: json['baselineStartDate'] as String? ?? "",
      baselineEndDate: json['baselineEndDate'] as String? ?? "",
      weight: (json['weight'] as num?)?.toInt() ?? 0,
      assignmentId: json['assignmentId'] as String? ?? "",
      draftPercentDone: (json['draftPercentDone'] as num?)?.toInt() ?? 0,
      draftPriority: (json['draftPriority'] as num?)?.toInt() ?? 0,
      draftStatus: (json['draftStatus'] as num?)?.toInt() ?? 0,
      wfStatus: json['wfStatus'] as String? ?? "",
      isOperationalTask: json['isOperationalTask'] as bool? ?? false,
      requestedDepartmentStr: json['requestedDepartmentStr'] as String? ?? "",
      assignedDepartmentStr: json['assignedDepartmentStr'] as String? ?? "",
    );

Map<String, dynamic> _$RemoteTasksToJson(RemoteTasks instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'project': instance.project,
      'taskOwnerStr': instance.taskOwnerStr,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'duration': instance.duration,
      'percentDone': instance.percentDone,
      'baselineStartDate': instance.baselineStartDate,
      'baselineEndDate': instance.baselineEndDate,
      'weight': instance.weight,
      'assignmentId': instance.assignmentId,
      'draftPercentDone': instance.draftPercentDone,
      'draftPriority': instance.draftPriority,
      'draftStatus': instance.draftStatus,
      'wfStatus': instance.wfStatus,
      'isOperationalTask': instance.isOperationalTask,
      'requestedDepartmentStr': instance.requestedDepartmentStr,
      'assignedDepartmentStr': instance.assignedDepartmentStr,
    };

RemoteProjectName _$RemoteProjectNameFromJson(Map<String, dynamic> json) =>
    RemoteProjectName(
      projectName: json['projectName'] as String? ?? "",
      currentProjectPhaseStr: json['currentProjectPhaseStr'] as String? ?? "",
    );

Map<String, dynamic> _$RemoteProjectNameToJson(RemoteProjectName instance) =>
    <String, dynamic>{
      'projectName': instance.projectName,
      'currentProjectPhaseStr': instance.currentProjectPhaseStr,
    };
