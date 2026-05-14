import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/project.dart';
import 'package:mofa/src/domain/repositories/get_all_projects_repository.dart';

class GetAllProjectsUseCase {
  final GetAllProjectsRepository _getAllProjectsRepository;

  GetAllProjectsUseCase(this._getAllProjectsRepository);

  Future<DataState<List<Project>>> call({
    required int pageSize,
    required int skip,
  }) async {
    return await _getAllProjectsRepository.getAllProjects(
      pageSize: pageSize,
      skip: skip,
    );
  }
}
