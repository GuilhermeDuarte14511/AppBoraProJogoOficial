import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../providers/home_controller.dart';
import '../widgets/activity_card.dart';
import '../widgets/home_bottom_navigation.dart';
import '../widgets/home_header.dart';
import '../widgets/next_game_card.dart';
import '../widgets/player_summary_card.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeControllerProvider);
    final controller = ref.read(homeControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: const HomeBottomNavigation(),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeHeader(
              nomeUsuario: state.nomeUsuario,
              fotoUrl: state.fotoUrl,
              hasNotification: state.hasNotification,
              onNotificationsTap: () {
                controller.goToNotifications();
                context.go('/notifications');
              },
            ),
            Expanded(
              child: state.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryNeon,
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(22, 34, 22, 28),
                      children: [
                        Text(
                          'Olá, ${state.nomeUsuario} 👋',
                          style: AppTypography.titleLarge.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 31,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Pronto para dar show em campo hoje?',
                          style: AppTypography.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 19,
                          ),
                        ),
                        if (state.errorMessage != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _HomeErrorBanner(message: state.errorMessage!),
                        ],
                        const SizedBox(height: 46),
                        PlayerSummaryCard(
                          overall: state.overall,
                          posicao: state.posicao,
                          gols: state.gols,
                          jogos: state.jogos,
                          assistencias: state.assistencias,
                        ),
                        const SizedBox(height: 44),
                        if (state.hasNextGame)
                          NextGameCard(
                            title: state.proximoJogoTitulo,
                            local: state.proximoJogoLocal,
                            date: state.proximoJogoData,
                            confirmados: state.confirmados,
                            limiteJogadores: state.limiteJogadores,
                            presencaConfirmada: state.presencaConfirmada,
                            onConfirm: controller.confirmarPresenca,
                            onCancel: controller.cancelarPresenca,
                          )
                        else
                          const _NoGamesCard(),
                        const SizedBox(height: 44),
                        Text(
                          'Minha Atividade',
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.textPrimary,
                            fontSize: 26,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: .96,
                          children: [
                            ActivityCard(
                              icon: Icons.groups_outlined,
                              title: 'Meus Grupos',
                              subtitle: 'Gerenciar',
                              iconColor: AppColors.purple,
                              badge: '3',
                              onTap: () {
                                controller.goToGroups();
                                context.go('/groups');
                              },
                            ),
                            ActivityCard(
                              icon: Icons.leaderboard_outlined,
                              title: 'Ranking',
                              subtitle: state.rankingPosicao == 0
                                  ? 'Sem posição'
                                  : 'Sua posição: #${state.rankingPosicao}',
                              iconColor: AppColors.gold,
                              watermark: Icons.emoji_events_outlined,
                              onTap: () {
                                controller.goToRanking();
                                context.go('/ranking');
                              },
                            ),
                            ActivityCard(
                              icon: Icons.trending_up,
                              title: 'Evolução',
                              subtitle:
                                  '+${state.evolucaoOverallMes} OVR este mês',
                              onTap: () {
                                controller.goToEvolution();
                                context.go('/player/joao/evolution');
                              },
                            ),
                            ActivityCard(
                              icon: Icons.payments_outlined,
                              title: 'Financeiro',
                              subtitle: state.financeiroEmDia
                                  ? 'Tudo em dia'
                                  : 'Pagamento pendente',
                              iconColor: AppColors.info,
                              showStatusDot: state.financeiroEmDia,
                              onTap: () {
                                controller.goToPayments();
                                context.go(
                                  '/groups/grupo-pelada-quarta/payments',
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeErrorBanner extends StatelessWidget {
  const _HomeErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.danger.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.danger.withValues(alpha: .35)),
      ),
      child: Text(
        message,
        style: AppTypography.caption.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}

class _NoGamesCard extends StatelessWidget {
  const _NoGamesCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.sports_soccer,
            color: AppColors.primaryNeon,
            size: 34,
          ),
          const SizedBox(height: 14),
          Text(
            'Você ainda não entrou em uma pelada',
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.textPrimary,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Crie seu primeiro grupo ou entre usando um código de convite.',
            style: AppTypography.body.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Criar grupo'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Entrar com código'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
