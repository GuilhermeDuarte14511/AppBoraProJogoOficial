import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../entities/ranking_entry.dart';
import '../repositories/ranking_repository.dart';

class GetGroupRankingUseCase {
  const GetGroupRankingUseCase(this._repository);

  final RankingRepository _repository;

  Future<Result<List<RankingEntry>>> call(String grupoId) async {
    if (grupoId.isEmpty) {
      return const Error(Failure(message: 'Grupo inválido'));
    }
    return Success(await _repository.getGroupRanking(grupoId));
  }
}
