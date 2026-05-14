import 'package:mofa/src/core/resources/data_state.dart';
import 'package:mofa/src/domain/entities/home/challenges.dart';
import 'package:mofa/src/domain/repositories/more_repository.dart';

class GetChallengesUseCase {
  final MoreRepository _moreRepository;

  GetChallengesUseCase(this._moreRepository);

  Future<DataState<List<Challenges>>> call({
    required int pageSize,
    required int skip,}) async {
    return await _moreRepository.getIssues(
      pageSize: pageSize,
      skip: skip,
    );
  }
}
