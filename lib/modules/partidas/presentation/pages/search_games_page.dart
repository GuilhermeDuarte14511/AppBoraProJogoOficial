import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';

class SearchGamesPage extends StatelessWidget {
  const SearchGamesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Procurar jogos',
      showBack: true,
      child: ListView(
        children: [
          const AppTextField(label: 'Cidade, quadra ou grupo', icon: Icons.search),
          const SizedBox(height: 16),
          _OpenGameCard(
            title: 'Pelada Quarta 21h',
            location: 'Arena Soccer Club',
            players: '12/14 confirmados',
            onTap: () => context.go('/join'),
          ),
          const SizedBox(height: 12),
          _OpenGameCard(
            title: 'Domingo Raiz',
            location: 'Campo Society Norte',
            players: '9/12 confirmados',
            onTap: () => context.go('/join'),
          ),
        ],
      ),
    );
  }
}

class _OpenGameCard extends StatelessWidget {
  const _OpenGameCard({required this.title, required this.location, required this.players, required this.onTap});

  final String title;
  final String location;
  final String players;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppBadge(label: 'Aceita convidados', color: AppColors.gold),
          const SizedBox(height: 12),
          Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryGreen)),
          Text('$location • $players'),
          const SizedBox(height: 16),
          AppButton(label: 'Pedir entrada', onPressed: onTap),
        ],
      ),
    );
  }
}
