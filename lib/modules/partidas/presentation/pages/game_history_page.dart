import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';

class GameHistoryPage extends StatelessWidget {
  const GameHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Histórico de partidas',
      showBack: true,
      child: ListView.separated(
        itemCount: 3,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final win = index != 2;
          return AppCard(
            borderColor: win ? AppColors.primaryGreen.withValues(alpha: .4) : AppColors.dangerRed.withValues(alpha: .4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBadge(label: win ? 'Vitória' : 'Derrota', color: win ? AppColors.primaryGreen : AppColors.dangerRed),
                const SizedBox(height: 12),
                Text('Pelada Quarta 21h', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(win ? 'Seu time 5 x 3 Rival' : 'Seu time 2 x 4 Rival'),
                const SizedBox(height: 8),
                const Text('1 gol • 2 assistências • Nota 8.5'),
              ],
            ),
          );
        },
      ),
    );
  }
}
