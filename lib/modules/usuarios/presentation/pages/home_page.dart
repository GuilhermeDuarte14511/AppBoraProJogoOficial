import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../partidas/presentation/widgets/game_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    final me = players.first;

    return AppScaffold(
      bottomNavigationBar: const AppBottomNav(index: 0),
      padding: EdgeInsets.zero,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: AppColors.primaryGreen, child: Icon(Icons.sports_soccer, color: Colors.black)),
              const SizedBox(width: 12),
              const Text('BORA JOGO', style: TextStyle(color: AppColors.primaryGreen, fontSize: 26, fontWeight: FontWeight.w900)),
              const Spacer(),
              IconButton(onPressed: () => context.go('/notifications'), icon: const Icon(Icons.notifications_none)),
            ],
          ),
          const SizedBox(height: 28),
          Text('Olá, ${me.nome} 👋', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          const Text('Pronto para dar show em campo hoje?'),
          const SizedBox(height: 24),
          AppCard(
            gradient: const LinearGradient(colors: [AppColors.surfaceDark, Color(0x332A4A18)]),
            child: Row(
              children: [
                AppBadge(label: '${me.overall}  ${me.posicaoPrincipal.abbreviation}'),
                const Spacer(),
                const _Kpi(value: '142', label: 'GOLS'),
                const _Kpi(value: '56', label: 'JOGOS'),
                const _Kpi(value: '38', label: 'ASSISTS'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GameCard(onTap: () => context.go('/games/partida-hoje')),
          const SizedBox(height: 28),
          Text('Minha Atividade', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.05,
            children: [
              _ActivityCard(icon: Icons.groups_outlined, title: 'Meus Grupos', subtitle: 'Gerenciar', onTap: () => context.go('/groups')),
              _ActivityCard(icon: Icons.leaderboard_outlined, title: 'Ranking', subtitle: 'Sua posição: #12', onTap: () => context.go('/ranking')),
              _ActivityCard(icon: Icons.history, title: 'Histórico', subtitle: 'Ver jogos', onTap: () => context.go('/games/history')),
              _ActivityCard(icon: Icons.payments_outlined, title: 'Financeiro', subtitle: 'Tudo em dia', onTap: () => context.go('/groups/grupo-pelada-quarta/payments')),
            ],
          ),
        ],
      ),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 18),
      child: Column(
        children: [
          Text(value, style: Theme.of(context).textTheme.headlineMedium),
          Text(label, style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.icon, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundColor: AppColors.primaryGreen.withValues(alpha: .18), child: Icon(icon, color: AppColors.primaryGreen)),
            const Spacer(),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            Text(subtitle, style: const TextStyle(color: AppColors.gold)),
          ],
        ),
      ),
    );
  }
}
