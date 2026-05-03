import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_button.dart';

class GameCard extends StatelessWidget {
  const GameCard({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: AppColors.primaryGreen.withValues(alpha: .35),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.timer_outlined, color: AppColors.gold),
              const SizedBox(width: 8),
              Text('PRÓXIMO JOGO', style: Theme.of(context).textTheme.labelLarge),
              const Spacer(),
              const AppBadge(label: 'Aberta', color: AppColors.primaryGreen),
            ],
          ),
          const SizedBox(height: 18),
          Text('Pelada Quarta 21h', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primaryGreen)),
          const SizedBox(height: 8),
          const Text('Arena Soccer Club  •  Hoje, 21:00'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppButton(label: 'Vou jogar', icon: Icons.check_circle_outline, onPressed: onTap),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppButton(label: 'Não vou', icon: Icons.cancel_outlined, isSecondary: true, onPressed: onTap),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
