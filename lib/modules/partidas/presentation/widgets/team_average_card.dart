import 'package:flutter/material.dart';

import '../../../../core/widgets/app_card.dart';

class TeamAverageCard extends StatelessWidget {
  const TeamAverageCard({required this.label, required this.average, super.key});

  final String label;
  final double average;

  @override
  Widget build(BuildContext context) {
    return AppCard(child: Text('$label • média ${average.toStringAsFixed(1)}'));
  }
}
