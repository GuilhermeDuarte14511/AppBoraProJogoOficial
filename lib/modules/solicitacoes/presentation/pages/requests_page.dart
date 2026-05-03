import 'package:flutter/material.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';

class RequestsPage extends StatelessWidget {
  const RequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Solicitações',
      showBack: true,
      child: ListView(
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Carlos quer entrar na Pelada Quarta 21h', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: AppButton(label: 'Aprovar', onPressed: () {})),
                  const SizedBox(width: 8),
                  Expanded(child: AppButton(label: 'Recusar', isSecondary: true, onPressed: () {})),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
