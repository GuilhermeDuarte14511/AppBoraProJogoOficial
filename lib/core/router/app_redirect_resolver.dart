import '../enums/onboarding_status_enum.dart';

String? resolveAppRedirect({
  required String location,
  required bool isAuthenticated,
  required OnboardingStatusEnum firstAccessStatus,
}) {
  final isAuthRoute = {
    '/splash',
    '/onboarding',
    '/login',
    '/register',
    '/forgot-password',
  }.contains(location);
  final isFirstAccessRoute = location.startsWith('/first-access');

  if (!isAuthenticated && !isAuthRoute) return '/login';

  if (isAuthenticated && firstAccessStatus != OnboardingStatusEnum.completo) {
    if (isFirstAccessRoute) return null;
    return firstAccessStatus.nextRoute;
  }

  if (isAuthenticated &&
      firstAccessStatus == OnboardingStatusEnum.completo &&
      (isAuthRoute || isFirstAccessRoute)) {
    return '/home';
  }

  return null;
}
