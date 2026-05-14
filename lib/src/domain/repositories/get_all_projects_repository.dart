import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/department.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/entities/home/project_details.dart';
import 'package:mofa/src/domain/entities/home/status_model.dart';

abstract class GetAllProjectsRepository {
  Future<DataState<List<Project>>> getAllProjects({
    required int pageSize,
    required int skip,
  });

  Future<DataState<ProjectDetails>> getProjectFullDetials({
    required String projectId,
  });
  Future<DataState<List<Department>>> getProjectDepartments();

  Future<DataState<List<StatusModel>>> getProjectStatus();
}
