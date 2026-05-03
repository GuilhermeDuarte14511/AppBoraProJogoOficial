import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/payment_status_badge.dart';

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Gestão de Pagamentos',
      showBack: true,
      child: ListView(
        children: const [
          AppCard(child: Text('Abril/2026 • 11 pagos • 3 pendentes')),
          SizedBox(height: 12),
          _PaymentRow(name: 'João J10', status: 'Pago', value: 'R\$ 120'),
          _PaymentRow(name: 'Lucas Lukinha', status: 'Pendente', value: 'R\$ 120'),
        ],
      ),
    );
  }
}

class MonthlyPaymentsPage extends StatelessWidget {
  const MonthlyPaymentsPage({super.key});

  @override
  Widget build(BuildContext context) => const PaymentsPage();
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.name, required this.status, required this.value});

  final String name;
  final String status;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        child: Row(
          children: [
            const Icon(Icons.payments_outlined, color: AppColors.primaryGreen),
            const SizedBox(width: 12),
            Expanded(child: Text(name)),
            Text(value),
            const SizedBox(width: 10),
            PaymentStatusBadge(status: status),
          ],
        ),
      ),
    );
  }
}
