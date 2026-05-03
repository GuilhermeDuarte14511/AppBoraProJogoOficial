import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/onboarding_step.dart';
import 'onboarding_state.dart';

final onboardingControllerProvider =
    NotifierProvider<OnboardingController, OnboardingState>(
      OnboardingController.new,
    );

class OnboardingController extends Notifier<OnboardingState> {
  @override
  OnboardingState build() => const OnboardingState();

  List<OnboardingStep> get steps => const [
    OnboardingStep(
      title: 'Organize sua pelada em poucos cliques',
      description:
          'Crie grupos, partidas e convide jogadores sem depender de listas perdidas no WhatsApp.',
      visual: OnboardingStepVisual.organization,
    ),
    OnboardingStep(
      title: 'Confirme presença e monte os times',
      description:
          'Veja quem vai jogar, controle lista de espera e sorteie times equilibrados.',
      visual: OnboardingStepVisual.teams,
    ),
    OnboardingStep(
      title: 'Controle pagamentos e mensalistas',
      description:
          'Acompanhe mensalidades, avulsos, pendências e caixa da pelada de forma simples.',
      visual: OnboardingStepVisual.payments,
    ),
    OnboardingStep(
      title: 'Evolua sua cartinha',
      description:
          'Registre gols, assistências, presenças e vitórias para melhorar seu overall.',
      visual: OnboardingStepVisual.cardEvolution,
    ),
  ];

  bool get isLast => state.currentIndex == steps.length - 1;

  void setIndex(int value) => state = state.copyWith(currentIndex: value);
}
