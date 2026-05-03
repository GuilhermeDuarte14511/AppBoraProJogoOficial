import '../../../../core/errors/result.dart';
import '../repositories/partida_repository.dart';

class SaveGameClosingDraftUseCase {
  const SaveGameClosingDraftUseCase(this._repository);

  final PartidaRepository _repository;

  Future<Result<void>> call(String partidaId) async {
    await _repository.saveClosingDraft(partidaId);
    return const Success(null);
  }
}
