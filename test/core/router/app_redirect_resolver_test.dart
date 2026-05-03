import 'package:flutter_test/flutter_test.dart';

import 'package:bora_jogo/core/enums/onboarding_status_enum.dart';
import 'package:bora_jogo/core/router/app_redirect_resolver.dart';

void main() {
  group('resolveAppRedirect', () {
    test('leva cadastro autenticado para o primeiro acesso', () {
      final redirect = resolveAppRedirect(
        location: '/register',
        isAuthenticated: true,
        firstAccessStatus: OnboardingStatusEnum.contaCriada,
      );

      expect(redirect, '/first-access/welcome');
    });

    test('leva visitante em rota protegida para login', () {
      final redirect = resolveAppRedirect(
        location: '/home',
        isAuthenticated: false,
        firstAccessStatus: OnboardingStatusEnum.naoIniciado,
      );

      expect(redirect, '/login');
    });

    test('mantem usuario no fluxo de primeiro acesso', () {
      final redirect = resolveAppRedirect(
        location: '/first-access/skills',
        isAuthenticated: true,
        firstAccessStatus: OnboardingStatusEnum.perfilTecnicoCompleto,
      );

      expect(redirect, isNull);
    });
  });
}
