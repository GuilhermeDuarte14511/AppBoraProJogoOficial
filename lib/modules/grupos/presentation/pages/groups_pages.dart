import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../usuarios/presentation/widgets/player_card.dart';
import '../widgets/group_card.dart';

class GroupsPage extends StatelessWidget {
  const GroupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Meus Grupos',
      bottomNavigationBar: const AppBottomNav(index: 2),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/groups/create'),
        child: const Icon(Icons.add),
      ),
      child: ListView(
        children: [
          GroupCard(onTap: () => context.go('/groups/grupo-pelada-quarta')),
          const SizedBox(height: 16),
          const AppCard(child: Text('Elite da Quarta • 12 membros ativos • Ranking ligado')),
        ],
      ),
    );
  }
}

class GroupDetailPage extends ConsumerWidget {
  const GroupDetailPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final group = ref.watch(mockGroupProvider);

    return AppScaffold(
      title: group.nome,
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            gradient: const LinearGradient(colors: [AppColors.surfaceDark, Color(0x332A4A18)]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(group.nome, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primaryGreen)),
                const SizedBox(height: 8),
                Text('${group.localPadrao} • ${group.diaSemana} às ${group.horarioPadrao}'),
                const SizedBox(height: 12),
                Text('Mensal R\$ ${group.valorMensal.toStringAsFixed(0)} • Avulso R\$ ${group.valorAvulso.toStringAsFixed(0)}'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _GroupAction(label: 'Dashboard', icon: Icons.dashboard_outlined, path: '/groups/${'grupo-pelada-quarta'}/dashboard'),
          _GroupAction(label: 'Jogadores', icon: Icons.groups, path: '/groups/${'grupo-pelada-quarta'}/players'),
          _GroupAction(label: 'Pagamentos', icon: Icons.payments, path: '/groups/${'grupo-pelada-quarta'}/payments'),
          _GroupAction(label: 'Caixa', icon: Icons.account_balance_wallet, path: '/groups/${'grupo-pelada-quarta'}/cash'),
          _GroupAction(label: 'Ranking', icon: Icons.leaderboard, path: '/groups/${'grupo-pelada-quarta'}/ranking'),
          _GroupAction(label: 'Cartinhas', icon: Icons.style, path: '/groups/${'grupo-pelada-quarta'}/cards'),
          _GroupAction(label: 'Configurações', icon: Icons.settings, path: '/groups/${'grupo-pelada-quarta'}/settings'),
        ],
      ),
    );
  }
}

class CreateGroupPage extends StatelessWidget {
  const CreateGroupPage({super.key});

  @override
  Widget build(BuildContext context) => const _GroupForm(title: 'Comece sua nova panela');
}

class EditGroupPage extends StatelessWidget {
  const EditGroupPage({super.key});

  @override
  Widget build(BuildContext context) => const _GroupForm(title: 'Editar grupo');
}

class GroupPlayersPage extends ConsumerWidget {
  const GroupPlayersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final players = ref.watch(mockPlayersProvider);
    return AppScaffold(
      title: 'Jogadores',
      showBack: true,
      child: ListView.separated(
        itemCount: players.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) => PlayerCard(player: players[index]),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Configurações',
      showBack: true,
      child: ListView(
        children: [
          const AppCard(
            gradient: LinearGradient(colors: [AppColors.surfaceDark, Color(0x332A4A18)]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.settings, color: AppColors.primaryGreen),
                SizedBox(height: 12),
                Text('Pelada Quarta 21h'),
                SizedBox(height: 6),
                Text('Ajustes do grupo, presença, convidados, ranking e cartinhas.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Permitir convidados'),
            subtitle: const Text('Jogadores podem chamar amigos para partidas abertas.'),
          ),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Aprovar jogadores externos'),
            subtitle: const Text('Admins revisam pedidos antes da entrada.'),
          ),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Atualizar ranking'),
            subtitle: const Text('Partidas finalizadas contam para a classificação.'),
          ),
          SwitchListTile(
            value: true,
            onChanged: (_) {},
            title: const Text('Evoluir cartinhas'),
            subtitle: const Text('Skills mudam conforme presença e estatísticas.'),
          ),
          const SizedBox(height: 16),
          AppButton(label: 'Salvar configurações', onPressed: () => context.go('/groups/grupo-pelada-quarta')),
        ],
      ),
    );
  }
}

class SimpleGroupPage extends StatelessWidget {
  const SimpleGroupPage({required this.title, required this.icon, super.key});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: title,
      showBack: true,
      child: AppCard(
        child: Column(
          children: [
            Icon(icon, size: 52, color: AppColors.primaryGreen),
            const SizedBox(height: 16),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Base pronta para conectar ao Firebase Data Connect.'),
          ],
        ),
      ),
    );
  }
}

class _GroupForm extends StatelessWidget {
  const _GroupForm({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: title,
      showBack: true,
      child: ListView(
        children: [
          const AppTextField(label: 'Nome do grupo', icon: Icons.groups_outlined),
          const SizedBox(height: 12),
          const AppTextField(label: 'Local padrão', icon: Icons.location_on_outlined),
          const SizedBox(height: 12),
          const AppTextField(label: 'Valor mensal', icon: Icons.payments_outlined),
          const SizedBox(height: 12),
          const AppTextField(label: 'Limite de jogadores', icon: Icons.numbers),
          const SizedBox(height: 24),
          AppButton(label: 'SALVAR GRUPO', onPressed: () => context.go('/groups/grupo-pelada-quarta')),
        ],
      ),
    );
  }
}

class _GroupAction extends StatelessWidget {
  const _GroupAction({required this.label, required this.icon, required this.path});

  final String label;
  final IconData icon;
  final String path;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        child: ListTile(
          leading: Icon(icon, color: AppColors.primaryGreen),
          title: Text(label),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go(path),
        ),
      ),
    );
  }
}
