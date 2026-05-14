part of 'project_details_bloc.dart';

@immutable
sealed class ProjectDetailsEvent {}

class GetProjectDetailsEvent extends ProjectDetailsEvent {
  final String projectId;

  GetProjectDetailsEvent({
    required this.projectId,
  });
}
