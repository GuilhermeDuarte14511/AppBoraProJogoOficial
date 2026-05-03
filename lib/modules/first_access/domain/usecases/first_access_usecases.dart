import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/errors/result.dart';
import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../entities/first_access_progress.dart';
import '../entities/first_access_snapshot.dart';
import '../entities/perfil_esportivo.dart';
import '../entities/perfil_tecnico.dart';
import '../repositories/first_access_repository.dart';

class GetFirstAccessProgressUseCase {
  const GetFirstAccessProgressUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<FirstAccessProgress>> call(String usuarioId) {
    return _repository.getProgress(usuarioId);
  }
}

class HasSeenFirstAccessOnboardingUseCase {
  const HasSeenFirstAccessOnboardingUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<bool>> call() => _repository.hasSeenOnboarding();
}

class UpdateFirstAccessStatusUseCase {
  const UpdateFirstAccessStatusUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<FirstAccessProgress>> call({
    required String usuarioId,
    required OnboardingStatusEnum status,
  }) {
    return _repository.updateStatus(usuarioId: usuarioId, status: status);
  }
}

class GetFirstAccessSnapshotUseCase {
  const GetFirstAccessSnapshotUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<FirstAccessSnapshot>> call(String usuarioId) async {
    final progressResult = await _repository.getProgress(usuarioId);
    if (progressResult case Error(failure: final failure)) {
      return Error(failure);
    }

    final perfil = (await _repository.getBasicProfile(usuarioId)).valueOrNull;
    final tecnico = (await _repository.getTechnicalProfile(
      usuarioId,
    )).valueOrNull;
    final skills = (await _repository.getSkills(usuarioId)).valueOrNull;
    final cartinha = (await _repository.getPlayerCard(usuarioId)).valueOrNull;

    return Success(
      FirstAccessSnapshot(
        progress: progressResult.valueOrNull!,
        perfilEsportivo: perfil,
        perfilTecnico: tecnico,
        skills: skills,
        cartinha: cartinha,
      ),
    );
  }
}

class SaveBasicSportsProfileUseCase {
  const SaveBasicSportsProfileUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<void>> call(PerfilEsportivo perfil) async {
    final result = await _repository.saveBasicProfile(perfil);
    if (result is Error<void>) return result;
    final statusResult = await _repository.updateStatus(
      usuarioId: perfil.usuarioId,
      status: OnboardingStatusEnum.perfilBasicoCompleto,
    );
    if (statusResult case Error(failure: final failure)) return Error(failure);
    return const Success(null);
  }
}

class SaveTechnicalProfileUseCase {
  const SaveTechnicalProfileUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<void>> call(PerfilTecnico perfil) async {
    final result = await _repository.saveTechnicalProfile(perfil);
    if (result is Error<void>) return result;
    final statusResult = await _repository.updateStatus(
      usuarioId: perfil.usuarioId,
      status: OnboardingStatusEnum.perfilTecnicoCompleto,
    );
    if (statusResult case Error(failure: final failure)) return Error(failure);
    return const Success(null);
  }
}

class SavePlayerSkillsUseCase {
  const SavePlayerSkillsUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<void>> call(JogadorSkills skills) async {
    final result = await _repository.saveSkills(skills);
    if (result is Error<void>) return result;
    final statusResult = await _repository.updateStatus(
      usuarioId: skills.usuarioId,
      status: OnboardingStatusEnum.skillsConfiguradas,
    );
    if (statusResult case Error(failure: final failure)) return Error(failure);
    return const Success(null);
  }
}

class GeneratePlayerCardUseCase {
  const GeneratePlayerCardUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<CartinhaJogador>> call({
    required PerfilEsportivo perfil,
    required JogadorSkills skills,
  }) async {
    final cartinha = CartinhaJogador(
      usuarioId: perfil.usuarioId,
      nome: perfil.nomeExibicao,
      apelido: perfil.apelido,
      fotoUrl: perfil.fotoUrl,
      posicao: perfil.posicaoPrincipal,
      peDominante: perfil.peDominante,
      numeroCamisa: perfil.numeroCamisa,
      skills: skills,
      jogos: 0,
      gols: 0,
      assistencias: 0,
      vitorias: 0,
      notaMedia: 0,
      melhoresDaPartida: 0,
    );
    final saveResult = await _repository.savePlayerCard(cartinha);
    if (saveResult case Error(failure: final failure)) return Error(failure);
    await _repository.updateStatus(
      usuarioId: perfil.usuarioId,
      status: OnboardingStatusEnum.cartinhaGerada,
    );
    return Success(cartinha);
  }
}

class CompleteFirstAccessUseCase {
  const CompleteFirstAccessUseCase(this._repository);

  final FirstAccessRepository _repository;

  Future<Result<FirstAccessProgress>> call(String usuarioId) {
    return _repository.updateStatus(
      usuarioId: usuarioId,
      status: OnboardingStatusEnum.completo,
    );
  }
}
