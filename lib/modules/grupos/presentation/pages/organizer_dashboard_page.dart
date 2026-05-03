import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';

class OrganizerDashboardPage extends StatelessWidget {
  const OrganizerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Dashboard do organizador',
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            gradient: const LinearGradient(colors: [Color(0xFF2D2400), AppColors.surfaceDark]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Elite da Quarta', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.gold)),
                const SizedBox(height: 8),
                const Text('14 jogadores • 12 confirmados • R\$ 1.840 em caixa'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: AppButton(label: 'Criar partida', onPressed: () => context.go('/games/create'))),
              const SizedBox(width: 10),
              Expanded(child: AppButton(label: 'Solicitações', isSecondary: true, onPressed: () => context.go('/requests'))),
            ],
          ),
          const SizedBox(height: 14),
          const _DashboardMetric(label: 'Presenças', value: '12/14', icon: Icons.check_circle_outline),
          SizedBox(height: 12),
          const _DashboardMetric(label: 'Pagamentos pendentes', value: '3', icon: Icons.payments_outlined),
          SizedBox(height: 12),
          const _DashboardMetric(label: 'Partidas finalizadas', value: '8', icon: Icons.flag_outlined),
        ],
      ),
    );
  }
}

class _DashboardMetric extends StatelessWidget {
  const _DashboardMetric({required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryGreen),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryGreen)),
        ],
      ),
    );
  }
}
