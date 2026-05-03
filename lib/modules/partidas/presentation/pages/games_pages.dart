import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_bottom_sheet.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../usuarios/presentation/widgets/player_card_compact.dart';
import '../widgets/game_card.dart';
import '../widgets/player_stats_bottom_sheet.dart';
import '../widgets/stat_counter.dart';
import '../widgets/team_card.dart';

class GamesPage extends StatelessWidget {
  const GamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Meus Jogos',
      bottomNavigationBar: const AppBottomNav(index: 1),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/games/create'),
        child: const Icon(Icons.add),
      ),
      child: ListView(children: [GameCard(onTap: () => context.go('/games/partida-hoje'))]),
    );
  }
}

class CreateGamePage extends StatelessWidget {
  const CreateGamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Criar partida',
      showBack: true,
      child: ListView(
        children: [
          const AppTextField(label: 'Título', icon: Icons.sports_soccer),
          const SizedBox(height: 12),
          const AppTextField(label: 'Local', icon: Icons.location_on_outlined),
          const SizedBox(height: 12),
          const AppTextField(label: 'Limite de jogadores', icon: Icons.groups_outlined),
          const SizedBox(height: 24),
          AppButton(label: 'CRIAR PARTIDA', onPressed: () => context.go('/games/partida-hoje')),
        ],
      ),
    );
  }
}

class GameDetailPage extends ConsumerWidget {
  const GameDetailPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final game = ref.watch(mockGameProvider);
    return AppScaffold(
      title: 'Detalhes da partida',
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppBadge(label: '12/14 confirmados'),
                const SizedBox(height: 14),
                Text(game.titulo, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primaryGreen)),
                Text('${game.local} • Hoje, 21:00'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppButton(label: 'Lista de presença', icon: Icons.checklist, onPressed: () => context.go('/games/${game.id}/presence')),
          const SizedBox(height: 10),
          AppButton(label: 'Sortear times', icon: Icons.shuffle, onPressed: () => context.go('/games/${game.id}/team-draw')),
          const SizedBox(height: 10),
          AppButton(label: 'Fechar partida', icon: Icons.flag, onPressed: () => context.go('/games/${game.id}/close')),
        ],
      ),
    );
  }
}

class PresenceListPage extends ConsumerWidget {
  const PresenceListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    return AppScaffold(
      title: 'Presenças',
      showBack: true,
      child: ListView.separated(
        itemCount: players.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) => AppCard(child: PlayerCardCompact(player: players[index], trailing: const AppBadge(label: 'Confirmado'))),
      ),
    );
  }
}

class TeamDrawPage extends ConsumerWidget {
  const TeamDrawPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    final teams = ref.watch(mockTeamsProvider);
    return AppScaffold(
      title: 'Sorteio de Times',
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Configurações', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 2, label: Text('2')),
                    ButtonSegment(value: 3, label: Text('3')),
                    ButtonSegment(value: 4, label: Text('4')),
                  ],
                  selected: const {2},
                  onSelectionChanged: (_) {},
                ),
                SwitchListTile(value: true, onChanged: (_) {}, title: const Text('Equilibrar por Overall')),
              ],
            ),
          ),
          const SizedBox(height: 14),
          AppCard(child: Column(children: players.map((p) => PlayerCardCompact(player: p)).toList())),
          const SizedBox(height: 14),
          AppButton(label: 'SORTEAR TIMES', icon: Icons.shuffle, onPressed: () {}),
          const SizedBox(height: 14),
          ...teams.map((team) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TeamCard(name: team.nome, players: team.jogadores, average: team.mediaOverall?.value.toDouble() ?? 0),
              )),
          AppButton(label: 'Salvar e Compartilhar', icon: Icons.share, isSecondary: true, onPressed: () => context.go('/games/partida-hoje')),
        ],
      ),
    );
  }
}

class CloseGamePage extends ConsumerWidget {
  const CloseGamePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teams = ref.watch(mockTeamsProvider);
    return AppScaffold(
      title: 'Fechar partida',
      showBack: true,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                const AppCard(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    AppBadge(label: 'Aguardando fechamento', color: AppColors.warningOrange),
                    SizedBox(height: 12),
                    Text('Pelada Quarta 21h • Hoje, 21:00'),
                    Text('Arena Soccer Club • Pelada Quarta 21h'),
                  ]),
                ),
                const SizedBox(height: 14),
                if (teams.isEmpty)
                  AppCard(
                    child: Column(
                      children: [
                        const Text('Essa partida ainda não possui times salvos'),
                        const SizedBox(height: 12),
                        AppButton(label: 'Criar times agora', onPressed: () => context.go('/games/partida-hoje/team-draw')),
                        const SizedBox(height: 8),
                        AppButton(label: 'Continuar sem times', isSecondary: true, onPressed: () {}),
                      ],
                    ),
                  )
                else
                  ...teams.map((team) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TeamCard(name: team.nome, players: team.jogadores, average: team.mediaOverall?.value.toDouble() ?? 0),
                      )),
                const AppTextField(label: 'Observações gerais', icon: Icons.notes),
              ],
            ),
          ),
          AppButton(label: 'Continuar para estatísticas', onPressed: () => context.go('/games/partida-hoje/stats')),
          const SizedBox(height: 8),
          AppButton(label: 'Salvar rascunho', isSecondary: true, onPressed: () {}),
        ],
      ),
    );
  }
}

class GameStatsPage extends ConsumerWidget {
  const GameStatsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    return AppScaffold(
      title: 'Lançar Estatísticas',
      showBack: true,
      child: Column(
        children: [
          Row(
            children: [
              Text('8 de 14 jogadores revisados', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryGreen)),
            ],
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(value: .57),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              itemCount: players.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final player = players[index];
                return AppCard(
                  borderColor: index == 0 ? AppColors.gold : null,
                  child: Column(
                    children: [
                      PlayerCardCompact(player: player, trailing: AppBadge(label: index.isEven ? 'Lançado' : 'Pendente')),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Expanded(child: StatCounter(label: 'Gols', value: 2)),
                          const SizedBox(width: 10),
                          const Expanded(child: StatCounter(label: 'Assist.', value: 1)),
                          IconButton(
                            onPressed: () => AppBottomSheet.show(context, PlayerStatsBottomSheet(player: player)),
                            icon: const Icon(Icons.tune),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          AppButton(label: 'Revisar e finalizar', onPressed: () => context.go('/games/partida-hoje/review')),
        ],
      ),
    );
  }
}

class GameReviewPage extends StatelessWidget {
  const GameReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Revisão final',
      showBack: true,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                AppCard(child: Text('Placar final: Time A 5 x 4 Time B')),
                SizedBox(height: 12),
                AppCard(child: Text('Total de gols lançados: 9')),
                SizedBox(height: 12),
                AppCard(child: Text('Melhor da partida: João J10')),
                SizedBox(height: 12),
                AppCard(child: Text('Essa ação atualizará ranking e cartinhas.')),
              ],
            ),
          ),
          AppButton(label: 'Finalizar partida', onPressed: () => context.go('/games/partida-hoje/finished')),
          const SizedBox(height: 8),
          AppButton(label: 'Voltar e ajustar', isSecondary: true, onPressed: () => context.pop()),
        ],
      ),
    );
  }
}

class GameFinishedPage extends StatelessWidget {
  const GameFinishedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Partida finalizada',
      child: ListView(
        children: [
          const Icon(Icons.check_circle, color: AppColors.primaryGreen, size: 82),
          const SizedBox(height: 16),
          Text('Partida finalizada com sucesso', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 20),
          const AppCard(child: Text('Ranking atualizado • Estatísticas salvas • Cartinhas atualizadas')),
          const SizedBox(height: 12),
          const AppCard(child: Text('Melhor da partida: João J10\nArtilheiro: Bruno Canhoto\nMaior evolução: Diego Motorzinho')),
          const SizedBox(height: 12),
          const AppCard(child: Text('João evoluiu!\nOVR 81 -> 82\nFinalização 78 -> 79')),
          const SizedBox(height: 20),
          AppButton(label: 'Ver ranking atualizado', onPressed: () => context.go('/ranking')),
          const SizedBox(height: 8),
          AppButton(label: 'Voltar para o grupo', isSecondary: true, onPressed: () => context.go('/groups/grupo-pelada-quarta')),
        ],
      ),
    );
  }
}

class SimpleGamePage extends StatelessWidget {
  const SimpleGamePage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => AppScaffold(title: title, showBack: true, child: AppCard(child: Text(title)));
}
