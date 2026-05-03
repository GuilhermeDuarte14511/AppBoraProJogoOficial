import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../repositories/partida_repository.dart';

class FinishGameUseCase {
  const FinishGameUseCase(this._repository);

  final PartidaRepository _repository;

  Future<Result<void>> call({required String partidaId}) async {
    if (partidaId.isEmpty) {
      return const Error(Failure(message: 'Partida inválida'));
    }
    await _repository.finishGame(partidaId);
    return const Success(null);
  }
}
