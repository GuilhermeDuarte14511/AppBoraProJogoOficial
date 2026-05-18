import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:bora_jogo/core/router/app_router.dart';
import 'package:bora_jogo/modules/home/presentation/widgets/home_bottom_navigation.dart';

void main() {
  test('registra as rotas principais do app', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final router = container.read(appRouterProvider);

    const paths = [
      '/splash',
      '/onboarding',
      '/login',
      '/register',
      '/forgot-password',
      '/complete-profile',
      '/setup-skills',
      '/first-access/welcome',
      '/first-access/basic-profile',
      '/first-access/level',
      '/first-access/skills',
      '/first-access/review',
      '/first-access/card-reveal',
      '/home',
      '/buscar',
      '/buscar/resultados',
      '/buscar/mapa',
      '/games',
      '/games/create',
      '/games/partida-hoje',
      '/games/partida-hoje/presence',
      '/games/partida-hoje/team-draw',
      '/games/partida-hoje/close',
      '/games/partida-hoje/stats',
      '/games/partida-hoje/review',
      '/games/partida-hoje/finished',
      '/games/history',
      '/groups',
      '/groups/create',
      '/groups/grupo-pelada-quarta',
      '/groups/grupo-pelada-quarta/players',
      '/groups/grupo-pelada-quarta/dashboard',
      '/groups/grupo-pelada-quarta/payments',
      '/groups/grupo-pelada-quarta/cash',
      '/groups/grupo-pelada-quarta/ranking',
      '/groups/grupo-pelada-quarta/cards',
      '/groups/grupo-pelada-quarta/settings',
      '/ranking',
      '/profile',
      '/player/joao/card',
      '/player/joao/evolution',
      '/profile/edit',
      '/profile/skills',
      '/requests',
      '/notifications',
      '/join',
    ];

    for (final path in paths) {
      final match = router.configuration.findMatch(Uri.parse(path));
      expect(
        match.isError,
        isFalse,
        reason: path,
      );
    }
  });

  testWidgets('navegacao inferior da Home abre Meus Jogos em JOGOS', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const Scaffold(
            body: Text('Home'),
            bottomNavigationBar: HomeBottomNavigation(),
          ),
        ),
        GoRoute(
          path: '/games',
          builder: (context, state) => const Scaffold(body: Text('Meus Jogos')),
        ),
        GoRoute(
          path: '/buscar',
          builder: (context, state) =>
              const Scaffold(body: Text('Procurar Jogos')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));

    await tester.tap(find.text('JOGOS'));
    await tester.pumpAndSettle();

    expect(find.text('Meus Jogos'), findsOneWidget);
    expect(find.text('Procurar Jogos'), findsNothing);
  });
}
