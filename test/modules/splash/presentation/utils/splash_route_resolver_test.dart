import 'package:bora_jogo/core/enums/onboarding_status_enum.dart';
import 'package:bora_jogo/modules/splash/presentation/utils/splash_route_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('resolveSplashRoute', () {
    test('leva usuario novo autenticado para primeiro acesso pos-login', () {
      final route = resolveSplashRoute(
        isAuthenticated: true,
        hasSeenOnboarding: false,
        firstAccessStatus: OnboardingStatusEnum.contaCriada,
      );

      expect(route, '/first-access/welcome');
    });

    test(
      'leva usuario autenticado que viu a introducao para primeiro acesso',
      () {
        final route = resolveSplashRoute(
          isAuthenticated: true,
          hasSeenOnboarding: true,
          firstAccessStatus: OnboardingStatusEnum.contaCriada,
        );

        expect(route, '/first-access/welcome');
      },
    );

    test(
      'leva usuario autenticado sem progresso para primeiro acesso pos-login',
      () {
        final route = resolveSplashRoute(
          isAuthenticated: true,
          hasSeenOnboarding: false,
          firstAccessStatus: OnboardingStatusEnum.naoIniciado,
        );

        expect(route, '/first-access/welcome');
      },
    );

    test('leva visitante que ja viu onboarding para login', () {
      final route = resolveSplashRoute(
        isAuthenticated: false,
        hasSeenOnboarding: true,
        firstAccessStatus: OnboardingStatusEnum.naoIniciado,
      );

      expect(route, '/login');
    });
  });
}
