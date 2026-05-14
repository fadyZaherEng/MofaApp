import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/task.dart';
import 'package:mofa/src/domain/repositories/more_repository.dart';

class GetTasksUseCase {
  final MoreRepository _moreRepository;

  GetTasksUseCase(this._moreRepository);

  Future<DataState<List<Task>>> call({
    required int pageSize,
    required int skip,
  }) async {
    return await _moreRepository.getTasks(
      pageSize: pageSize,
      skip: skip,
    );
  }
}
