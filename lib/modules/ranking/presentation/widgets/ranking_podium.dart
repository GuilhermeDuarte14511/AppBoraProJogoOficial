import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/ranking_entry.dart';

class RankingPodium extends StatelessWidget {
  const RankingPodium({required this.entries, super.key});

  final List<RankingEntry> entries;

  @override
  Widget build(BuildContext context) {
    final podium = entries.isEmpty ? <RankingEntry>[] : entries;

    return AppCard(
      gradient: const LinearGradient(colors: [Color(0xFF2D2400), Color(0xFF171F33)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (final entry in podium)
            _Podium(
              name: entry.apelido,
              score: '${entry.pontos}',
              place: '${entry.posicao}',
              highlight: entry.posicao == 1,
            ),
        ],
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  const _Podium({required this.name, required this.score, required this.place, this.highlight = false});

  final String name;
  final String score;
  final String place;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: highlight ? 34 : 26,
          backgroundColor: highlight ? AppColors.gold : AppColors.surfaceDarkHigh,
          child: Text(place, style: TextStyle(color: highlight ? Colors.black : AppColors.textPrimaryDark)),
        ),
        const SizedBox(height: 8),
        Text(name),
        Text('$score pts', style: const TextStyle(color: AppColors.primaryGreen)),
      ],
    );
  }
}
