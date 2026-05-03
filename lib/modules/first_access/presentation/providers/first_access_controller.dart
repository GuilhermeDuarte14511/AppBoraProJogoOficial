import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../../core/errors/result.dart';
import '../../../auth/di/auth_providers.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../../di/first_access_providers.dart';
import '../../domain/entities/perfil_esportivo.dart';
import '../../domain/entities/perfil_tecnico.dart';
import '../../domain/services/first_access_skill_service.dart';
import 'first_access_state.dart';

final firstAccessControllerProvider =
    NotifierProvider<FirstAccessController, FirstAccessState>(
      FirstAccessController.new,
    );

class FirstAccessController extends Notifier<FirstAccessState> {
  static const _skillService = FirstAccessSkillService();

  @override
  FirstAccessState build() {
    Future.microtask(loadProgress);
    return const FirstAccessState();
  }

  Future<void> loadProgress() async {
    final usuarioId = _usuarioIdOrNull();
    final onboardingResult = await ref
        .read(hasSeenFirstAccessOnboardingUseCaseProvider)
        .call();

    if (onboardingResult case Success(value: final seen)) {
      state = state.copyWith(hasSeenOnboarding: seen);
    }
    if (usuarioId == null) return;

    state = state.copyWith(isLoading: true, clearError: true);
    final snapshotResult = await ref
        .read(getFirstAccessSnapshotUseCaseProvider)
        .call(usuarioId);

    if (snapshotResult case Error(failure: final failure)) {
      state = state.copyWith(isLoading: false, errorMessage: failure.message);
      return;
    }

    final snapshot = snapshotResult.valueOrNull!;

    state = state.copyWith(
      isLoading: false,
      status: snapshot.progress.status,
      perfilEsportivo: snapshot.perfilEsportivo,
      perfilTecnico: snapshot.perfilTecnico,
      skills: snapshot.skills,
      cartinha: snapshot.cartinha,
      currentStep: _stepFor(snapshot.progress.status),
    );
  }

  Future<void> markOnboardingSeen() async {
    state = state.copyWith(hasSeenOnboarding: true);
  }

  Future<void> markAccountCreated() async {
    final usuarioId = _requireUsuarioId();
    if (usuarioId == null) return;
    await ref
        .read(updateFirstAccessStatusUseCaseProvider)
        .call(usuarioId: usuarioId, status: OnboardingStatusEnum.contaCriada);
    state = state.copyWith(
      status: OnboardingStatusEnum.contaCriada,
      currentStep: 1,
    );
  }

  Future<bool> saveBasicProfile({
    required String nomeExibicao,
    String? apelido,
    String? cidade,
    required PosicaoJogadorEnum posicao,
    required PeDominanteEnum peDominante,
    int? numeroCamisa,
  }) async {
    final error = _validateBasicProfile(nomeExibicao, numeroCamisa);
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return false;
    }
    final usuarioId = _requireUsuarioId();
    if (usuarioId == null) return false;

    final perfil = PerfilEsportivo(
      usuarioId: usuarioId,
      nomeExibicao: nomeExibicao.trim(),
      apelido: _emptyToNull(apelido),
      cidade: _emptyToNull(cidade),
      posicaoPrincipal: posicao,
      peDominante: peDominante,
      numeroCamisa: numeroCamisa,
    );
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(saveBasicSportsProfileUseCaseProvider)
        .call(perfil);
    return _finishStep(
      result,
      status: OnboardingStatusEnum.perfilBasicoCompleto,
      perfil: perfil,
      step: 2,
    );
  }

  Future<bool> saveTechnicalProfile({
    required NivelTecnicoEnum nivelTecnico,
    required TipoJogadorEnum tipoJogador,
    required List<String> estilosDeJogo,
  }) async {
    final usuarioId = _requireUsuarioId();
    if (usuarioId == null) return false;

    final perfil = PerfilTecnico(
      usuarioId: usuarioId,
      nivelTecnico: nivelTecnico,
      tipoJogador: tipoJogador,
      estilosDeJogo: estilosDeJogo,
    );
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(saveTechnicalProfileUseCaseProvider)
        .call(perfil);
    final ok = await _finishStep(
      result,
      status: OnboardingStatusEnum.perfilTecnicoCompleto,
      tecnico: perfil,
      step: 3,
    );
    if (ok) generateSuggestedSkills();
    return ok;
  }

  void generateSuggestedSkills() {
    final perfil = state.perfilEsportivo;
    final tecnico = state.perfilTecnico;
    if (perfil == null || tecnico == null) return;
    final usuarioId = _requireUsuarioId();
    if (usuarioId == null) return;

    final skills = _skillService.suggestSkills(
      usuarioId: usuarioId,
      nivelTecnico: tecnico.nivelTecnico,
      posicao: perfil.posicaoPrincipal,
    );
    state = state.copyWith(skills: skills);
  }

  void updateSkill(SkillJogadorEnum skill, int value) {
    final current = state.skills;
    if (current == null) {
      generateSuggestedSkills();
      return;
    }
    final posicao =
        state.perfilEsportivo?.posicaoPrincipal ?? PosicaoJogadorEnum.atacante;
    state = state.copyWith(
      skills: _skillService.updateSkill(
        skills: current,
        posicao: posicao,
        skill: skill,
        value: value,
      ),
      clearError: true,
    );
  }

  int calculateCurrentOverall() => state.skills?.overall.value ?? 0;

  Future<bool> saveSkills() async {
    final skills = state.skills;
    if (skills == null) {
      state = state.copyWith(
        errorMessage: 'Configure suas skills para continuar.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref.read(savePlayerSkillsUseCaseProvider).call(skills);
    return _finishStep(
      result,
      status: OnboardingStatusEnum.skillsConfiguradas,
      skills: skills,
      step: 4,
    );
  }

  void reviewProfile() {
    state = state.copyWith(currentStep: 4, clearError: true);
  }

  Future<bool> generatePlayerCard() async {
    final perfil = state.perfilEsportivo;
    final skills = state.skills;
    if (perfil == null || state.perfilTecnico == null || skills == null) {
      state = state.copyWith(
        errorMessage: 'Complete perfil e skills antes de gerar sua cartinha.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(generatePlayerCardUseCaseProvider)
        .call(perfil: perfil, skills: skills);
    state = state.copyWith(isLoading: false);
    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }
    state = state.copyWith(
      status: OnboardingStatusEnum.cartinhaGerada,
      cartinha: result.valueOrNull,
    );
    return true;
  }

  Future<bool> completeFirstAccess() async {
    final usuarioId = _requireUsuarioId();
    if (usuarioId == null) return false;

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(completeFirstAccessUseCaseProvider)
        .call(usuarioId);
    state = state.copyWith(isLoading: false);
    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }
    state = state.copyWith(status: OnboardingStatusEnum.completo);
    return true;
  }

  void goToNextStep() {
    state = state.copyWith(currentStep: (state.currentStep + 1).clamp(1, 4));
  }

  void goToPreviousStep() {
    state = state.copyWith(currentStep: (state.currentStep - 1).clamp(1, 4));
  }

  Future<bool> _finishStep(
    Result<void> result, {
    required OnboardingStatusEnum status,
    PerfilEsportivo? perfil,
    PerfilTecnico? tecnico,
    JogadorSkills? skills,
    required int step,
  }) async {
    state = state.copyWith(isLoading: false);
    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }
    state = state.copyWith(
      status: status,
      perfilEsportivo: perfil,
      perfilTecnico: tecnico,
      skills: skills,
      currentStep: step,
    );
    return true;
  }

  String? _validateBasicProfile(String nome, int? numeroCamisa) {
    if (nome.trim().isEmpty) return 'Informe seu nome de exibição.';
    if (numeroCamisa != null && (numeroCamisa < 1 || numeroCamisa > 99)) {
      return 'A camisa deve ficar entre 1 e 99.';
    }
    return null;
  }

  int _stepFor(OnboardingStatusEnum status) => switch (status) {
    OnboardingStatusEnum.naoIniciado || OnboardingStatusEnum.contaCriada => 1,
    OnboardingStatusEnum.perfilBasicoCompleto => 2,
    OnboardingStatusEnum.perfilTecnicoCompleto => 3,
    OnboardingStatusEnum.skillsConfiguradas ||
    OnboardingStatusEnum.cartinhaGerada ||
    OnboardingStatusEnum.completo => 4,
  };

  String? _usuarioIdOrNull() =>
      ref.read(getCurrentUserUseCaseProvider).call()?.uid;

  String? _requireUsuarioId() {
    final usuarioId = _usuarioIdOrNull();
    if (usuarioId == null) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Entre novamente para continuar.',
      );
    }
    return usuarioId;
  }

  String? _emptyToNull(String? value) {
    final clean = value?.trim();
    return clean == null || clean.isEmpty ? null : clean;
  }
}
