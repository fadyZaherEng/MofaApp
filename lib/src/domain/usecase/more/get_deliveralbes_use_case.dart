import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/deliverables.dart';
import 'package:mofa/src/domain/repositories/more_repository.dart';

class GetDeliverablesUseCase {
  final MoreRepository _moreRepository;

  GetDeliverablesUseCase(this._moreRepository);

  Future<DataState<List<Deliverbles>>> call({
    required int pageSize,
    required int skip,
  }) async {
    return await _moreRepository.getDeliverables(
      pageSize: pageSize,
      skip: skip,
    );
  }
}
