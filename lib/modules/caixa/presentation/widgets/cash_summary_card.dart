import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class CashSummaryCard extends StatelessWidget {
  const CashSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          const Icon(Icons.account_balance_wallet, color: AppColors.primaryGreen),
          const SizedBox(width: 12),
          Expanded(child: Text('Saldo do grupo', style: Theme.of(context).textTheme.titleMedium)),
          Text('R\$ 1.840', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryGreen)),
        ],
      ),
    );
  }
}
