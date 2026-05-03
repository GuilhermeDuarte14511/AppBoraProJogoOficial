import '../../../../core/enums/onboarding_status_enum.dart';

String resolveSplashRoute({
  required bool isAuthenticated,
  required bool hasSeenOnboarding,
  required OnboardingStatusEnum firstAccessStatus,
}) {
  if (!isAuthenticated) {
    return hasSeenOnboarding ? '/login' : '/onboarding';
  }

  return firstAccessStatus.nextRoute;
}
