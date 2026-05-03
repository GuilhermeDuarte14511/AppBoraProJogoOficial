import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/di/mock_data_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../cartinhas/presentation/widgets/evolution_card.dart';
import '../../../cartinhas/presentation/widgets/player_collectible_card.dart';
import '../widgets/player_skill_chip.dart';

class PlayerProfilePage extends ConsumerWidget {
  const PlayerProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final player = ref.watch(mockPlayersProvider).first;
    return AppScaffold(
      title: 'Perfil',
      bottomNavigationBar: const AppBottomNav(index: 4),
      child: ListView(
        children: [
          PlayerCollectibleCard(player: player),
          const SizedBox(height: 16),
          const AppCard(child: Text('Atacante letal com faro de gol. Especialista em jogadas de velocidade pelas pontas.')),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: const [
              PlayerSkillChip(label: 'RIT', value: 88),
              PlayerSkillChip(label: 'FIN', value: 82),
              PlayerSkillChip(label: 'PAS', value: 78),
            ],
          ),
        ],
      ),
    );
  }
}

class PlayerCardPage extends ConsumerWidget {
  const PlayerCardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => AppScaffold(
        title: 'Cartinha',
        showBack: true,
        child: Center(child: PlayerCollectibleCard(player: ref.watch(mockPlayersProvider).first)),
      );
}

class PlayerEvolutionPage extends StatelessWidget {
  const PlayerEvolutionPage({super.key});

  @override
  Widget build(BuildContext context) => const AppScaffold(
        title: 'Evolução',
        showBack: true,
        child: Column(children: [EvolutionCard()]),
      );
}

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Editar perfil',
      showBack: true,
      child: ListView(
        children: const [
          AppTextField(label: 'Nome', icon: Icons.person),
          SizedBox(height: 12),
          AppTextField(label: 'Apelido', icon: Icons.badge),
          SizedBox(height: 12),
          AppTextField(label: 'Cidade', icon: Icons.location_city),
        ],
      ),
    );
  }
}

class EditSkillsPage extends StatelessWidget {
  const EditSkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Editar skills',
      showBack: true,
      child: ListView(
        children: [
          for (final skill in ['Ritmo', 'Finalização', 'Passe', 'Drible', 'Defesa', 'Físico'])
            ListTile(
              title: Text(skill),
              subtitle: Slider(value: 78, min: 0, max: 99, onChanged: (_) {}),
              trailing: const Text('78'),
            ),
          AppButton(label: 'Salvar skills', onPressed: () {}),
        ],
      ),
    );
  }
}

class InvitePlayersPage extends StatelessWidget {
  const InvitePlayersPage({super.key});

  @override
  Widget build(BuildContext context) => const _SimpleUserPage(title: 'Convidar jogadores', icon: Icons.person_add_alt);
}

class JoinGroupPage extends StatelessWidget {
  const JoinGroupPage({super.key});

  @override
  Widget build(BuildContext context) => const _SimpleUserPage(title: 'Entrar em grupo', icon: Icons.login);
}

class _SimpleUserPage extends StatelessWidget {
  const _SimpleUserPage({required this.title, required this.icon});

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
            Icon(icon, color: AppColors.primaryGreen, size: 56),
            const SizedBox(height: 16),
            Text(title),
          ],
        ),
      ),
    );
  }
}
