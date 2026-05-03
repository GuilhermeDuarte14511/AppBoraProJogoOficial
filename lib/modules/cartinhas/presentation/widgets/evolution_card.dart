import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class EvolutionCard extends StatelessWidget {
  const EvolutionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: AppColors.primaryGreen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('João evoluiu!', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('OVR 81 -> 82'),
          const Text('Finalização 78 -> 79'),
          const Text('Motivo: 3 gols nas últimas partidas'),
        ],
      ),
    );
  }
}
