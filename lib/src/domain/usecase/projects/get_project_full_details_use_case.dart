import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/entities/home/project_details.dart';
import 'package:mofa/src/domain/repositories/get_all_projects_repository.dart';

class GetProjectFullDetailsUseCase {
  final GetAllProjectsRepository _getAllProjectsRepository;

  GetProjectFullDetailsUseCase(this._getAllProjectsRepository);

  Future<DataState<ProjectDetails>> call({
    required String projectId,
}) async {
    return await _getAllProjectsRepository.getProjectFullDetials(projectId: projectId);
  }
}
