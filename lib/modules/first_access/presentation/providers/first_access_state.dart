import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../../domain/entities/perfil_esportivo.dart';
import '../../domain/entities/perfil_tecnico.dart';

class FirstAccessState {
  const FirstAccessState({
    this.isLoading = false,
    this.errorMessage,
    this.status = OnboardingStatusEnum.naoIniciado,
    this.perfilEsportivo,
    this.perfilTecnico,
    this.skills,
    this.cartinha,
    this.currentStep = 1,
    this.hasSeenOnboarding = false,
  });

  final bool isLoading;
  final String? errorMessage;
  final OnboardingStatusEnum status;
  final PerfilEsportivo? perfilEsportivo;
  final PerfilTecnico? perfilTecnico;
  final JogadorSkills? skills;
  final CartinhaJogador? cartinha;
  final int currentStep;
  final bool hasSeenOnboarding;

  bool get isComplete => status == OnboardingStatusEnum.completo;

  FirstAccessState copyWith({
    bool? isLoading,
    String? errorMessage,
    OnboardingStatusEnum? status,
    PerfilEsportivo? perfilEsportivo,
    PerfilTecnico? perfilTecnico,
    JogadorSkills? skills,
    CartinhaJogador? cartinha,
    int? currentStep,
    bool? hasSeenOnboarding,
    bool clearError = false,
  }) {
    return FirstAccessState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      perfilEsportivo: perfilEsportivo ?? this.perfilEsportivo,
      perfilTecnico: perfilTecnico ?? this.perfilTecnico,
      skills: skills ?? this.skills,
      cartinha: cartinha ?? this.cartinha,
      currentStep: currentStep ?? this.currentStep,
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
    );
  }
}
