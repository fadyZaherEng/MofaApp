import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:mofa/src/domain/entities/shared/status.dart';

class Task extends Equatable {
  final String id;
  final String name;
  final ProjectModel project;
  final String taskOwnerStr;
  final String taskStartDate;
  final String taskEndDate;
  final int duration;
  final int percentDone;
  final String baselineStartDate;
  final String baselineEndDate;
  final int weight;
  final String assignmentId;
  final int draftPercentDone;
  final int draftPriority;
  final int draftStatus;
  final String wfStatus;
  final Color statusColor;
  final int numberOfDays;
  final Status achievement;
  final bool  isOperationalTask;
  final String  requestedDepartmentStr;
  final String  assignedDepartmentStr;

  const Task({
    this.id = '',
    this.statusColor = Colors.transparent,
    this.numberOfDays = 0,
    this.taskStartDate = '',
    this.taskEndDate = '',
    this.achievement = const Status(),
    this.name = '',
    this.project = const ProjectModel(),
    this.taskOwnerStr = '',
    this.duration = 0,
    this.percentDone = 0,
    this.baselineStartDate = '',
    this.baselineEndDate = '',
    this.weight = 0,
    this.assignmentId = '',
    this.draftPercentDone = 0,
    this.draftPriority = 0,
    this.draftStatus = 0,
    this.wfStatus = '',
    this.isOperationalTask = false,
    this.requestedDepartmentStr = '',
    this.assignedDepartmentStr = '',
  });

  @override
  List<Object?> get props => [
        id,
         statusColor,
        numberOfDays,
        taskStartDate,
        taskEndDate,
        achievement,
        name,
        project,
        taskOwnerStr,
        duration,
        percentDone,
        baselineStartDate,
        baselineEndDate,
        weight,
        assignmentId,
        draftPercentDone,
        draftPriority,
        draftStatus,
        wfStatus,
        isOperationalTask,
        requestedDepartmentStr,
        assignedDepartmentStr,
      ];
}

class ProjectModel extends Equatable {
  final String projectName;
  final String currentProjectPhaseStr;

  const ProjectModel({
    this.projectName = '',
    this.currentProjectPhaseStr = '',
  });

  @override
  List<Object?> get props => [
        projectName,
        currentProjectPhaseStr,
      ];
}
