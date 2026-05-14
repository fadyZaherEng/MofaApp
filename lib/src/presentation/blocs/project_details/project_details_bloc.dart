import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/project_details.dart';
import 'package:mofa/src/domain/usecase/projects/get_project_full_details_use_case.dart';

part 'project_details_event.dart';

part 'project_details_state.dart';

class ProjectDetailsBloc
    extends Bloc<ProjectDetailsEvent, ProjectDetailsState> {
  final GetProjectFullDetailsUseCase _getProjectFullDetailsUseCase;

  ProjectDetailsBloc(
    this._getProjectFullDetailsUseCase,
  ) : super(ProjectDetailsInitial()) {
    on<GetProjectDetailsEvent>(_onGetProjectDetailsEvent);
  }

  FutureOr<void> _onGetProjectDetailsEvent(
      GetProjectDetailsEvent event, Emitter<ProjectDetailsState> emit) async {
    emit(ProjectDetailsLoadingState());
    DataState<ProjectDetails> projectDetails =
        await _getProjectFullDetailsUseCase(projectId: event.projectId);
    if (projectDetails is DataSuccess) {
      emit(ProjectDetailsSuccessState(
          projectDetails: projectDetails.data ?? const ProjectDetails()));
    } else {
      emit(ProjectDetailsErrorState(message: projectDetails.message ?? ""));
    }
  }
}
