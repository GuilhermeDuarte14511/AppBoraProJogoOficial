import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../../../core/widgets/app_card.dart';

class GroupCard extends StatelessWidget {
  const GroupCard({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundColor: AppColors.primaryGreen, child: Icon(Icons.groups, color: Colors.black)),
                const SizedBox(width: 12),
                Expanded(child: Text('Pelada Quarta 21h', style: Theme.of(context).textTheme.titleLarge)),
                const AppBadge(label: '14 jogadores'),
              ],
            ),
            const SizedBox(height: 14),
            const Text('Arena Soccer Club • Mensal R\$ 120 • Avulso R\$ 30'),
          ],
        ),
      ),
    );
  }
}
