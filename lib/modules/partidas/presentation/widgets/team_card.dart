import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../usuarios/domain/entities/usuario.dart';

class TeamCard extends StatelessWidget {
  const TeamCard({required this.name, required this.players, required this.average, super.key});

  final String name;
  final List<Usuario> players;
  final double average;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: AppColors.gold.withValues(alpha: .5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(name, style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              Text('Média ${average.toStringAsFixed(1)}', style: const TextStyle(color: AppColors.gold)),
            ],
          ),
          const SizedBox(height: 12),
          ...players.map((p) => Text('${p.apelido} • ${p.overall} OVR')),
        ],
      ),
    );
  }
}
