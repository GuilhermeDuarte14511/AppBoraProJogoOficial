import 'package:flutter/material.dart';

import '../../../../core/widgets/app_card.dart';

class RankingListItem extends StatelessWidget {
  const RankingListItem({required this.position, required this.name, required this.points, super.key});

  final int position;
  final String name;
  final int points;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Text('#$position', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(width: 16),
          Expanded(child: Text(name)),
          Text('$points pts'),
        ],
      ),
    );
  }
}
