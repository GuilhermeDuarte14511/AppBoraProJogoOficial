import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/usuario.dart';
import 'player_card_compact.dart';

class PlayerCard extends StatelessWidget {
  const PlayerCard({required this.player, super.key});

  final Usuario player;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: player.overall >= 84 ? AppColors.gold.withValues(alpha: .7) : null,
      child: PlayerCardCompact(player: player),
    );
  }
}
