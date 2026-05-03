enum OnboardingStatusEnum {
  naoIniciado,
  contaCriada,
  perfilBasicoCompleto,
  perfilTecnicoCompleto,
  skillsConfiguradas,
  cartinhaGerada,
  completo,
}

extension OnboardingStatusRoute on OnboardingStatusEnum {
  String get nextRoute => switch (this) {
    OnboardingStatusEnum.naoIniciado => '/first-access/welcome',
    OnboardingStatusEnum.contaCriada => '/first-access/welcome',
    OnboardingStatusEnum.perfilBasicoCompleto => '/first-access/level',
    OnboardingStatusEnum.perfilTecnicoCompleto => '/first-access/skills',
    OnboardingStatusEnum.skillsConfiguradas => '/first-access/review',
    OnboardingStatusEnum.cartinhaGerada => '/first-access/card-reveal',
    OnboardingStatusEnum.completo => '/home',
  };
}
