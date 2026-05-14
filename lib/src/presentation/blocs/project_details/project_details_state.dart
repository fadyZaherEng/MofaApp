part of 'project_details_bloc.dart';

@immutable
sealed class ProjectDetailsState {}

final class ProjectDetailsInitial extends ProjectDetailsState {}

final class ProjectDetailsLoadingState extends ProjectDetailsState {}

final class ProjectDetailsSuccessState extends ProjectDetailsState {
  final ProjectDetails projectDetails;

  ProjectDetailsSuccessState({
    required this.projectDetails,
  });
}

final class ProjectDetailsErrorState extends ProjectDetailsState {
  final String message;

  ProjectDetailsErrorState({
    required this.message,
  });
}
