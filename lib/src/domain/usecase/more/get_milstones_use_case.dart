import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/milstones.dart';
import 'package:mofa/src/domain/repositories/more_repository.dart';

class GetMilstonesUseCase {
  final MoreRepository _moreRepository;

  GetMilstonesUseCase(this._moreRepository);

  Future<DataState<List<ProjectMilstones>>> call({
    required String projectId,
    required int pageSize,
    required int skip,
  }) async {
    return await _moreRepository.getProjectMilestones(
      projectId: projectId,
      pageSize: pageSize,
      skip: skip,
    );
  }
}
