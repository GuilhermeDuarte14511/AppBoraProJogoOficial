class OnboardingStep {
  const OnboardingStep({
    required this.title,
    required this.description,
    required this.visual,
  });

  final String title;
  final String description;
  final OnboardingStepVisual visual;
}

enum OnboardingStepVisual { organization, teams, payments, cardEvolution }
