import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/errors/result.dart';
import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../entities/first_access_progress.dart';
import '../entities/perfil_esportivo.dart';
import '../entities/perfil_tecnico.dart';

abstract interface class FirstAccessRepository {
  Future<Result<bool>> hasSeenOnboarding();

  Future<Result<void>> markOnboardingSeen();

  Future<Result<FirstAccessProgress>> getProgress(String usuarioId);

  Future<Result<FirstAccessProgress>> updateStatus({
    required String usuarioId,
    required OnboardingStatusEnum status,
  });

  Future<Result<void>> saveBasicProfile(PerfilEsportivo perfil);

  Future<Result<void>> saveTechnicalProfile(PerfilTecnico perfil);

  Future<Result<void>> saveSkills(JogadorSkills skills);

  Future<Result<void>> savePlayerCard(CartinhaJogador cartinha);

  Future<Result<PerfilEsportivo?>> getBasicProfile(String usuarioId);

  Future<Result<PerfilTecnico?>> getTechnicalProfile(String usuarioId);

  Future<Result<JogadorSkills?>> getSkills(String usuarioId);

  Future<Result<CartinhaJogador?>> getPlayerCard(String usuarioId);
}
