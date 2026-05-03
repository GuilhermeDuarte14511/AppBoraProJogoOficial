import 'package:flutter/material.dart';

import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      title: 'Notificações',
      showBack: true,
      child: Column(
        children: [
          AppCard(child: Text('João confirmou presença na Pelada Quarta 21h')),
          SizedBox(height: 12),
          AppCard(child: Text('Pagamento de Lucas aguardando confirmação')),
        ],
      ),
    );
  }
}
