import 'package:flutter/material.dart';

import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../widgets/cash_summary_card.dart';

class CashPage extends StatelessWidget {
  const CashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'Controle Financeiro',
      showBack: true,
      child: Column(
        children: [
          CashSummaryCard(),
          SizedBox(height: 12),
          AppCard(child: Text('Entrada • Mensalidade João • R\$ 120')),
          SizedBox(height: 12),
          AppCard(child: Text('Saída • Aluguel quadra • R\$ 300')),
        ],
      ),
    );
  }
}
