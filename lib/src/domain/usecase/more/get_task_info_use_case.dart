import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/task.dart';
import 'package:mofa/src/domain/repositories/more_repository.dart';

class GetTaskInfoUseCase {
  final MoreRepository _moreRepository;

  GetTaskInfoUseCase(this._moreRepository);

  Future<DataState<Task>> call({
    required String id,
    required int pageSize,
    required int skip,
  }) async {
    return await _moreRepository.getTaskInfo(
      id: id,
      pageSize: pageSize,
      skip: skip,
    );
  }
}
