import 'package:flutter/material.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../usuarios/domain/entities/usuario.dart';

class PlayerCollectibleCard extends StatelessWidget {
  const PlayerCollectibleCard({required this.player, this.compact = false, super.key});

  final Usuario player;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxWidth: compact ? 150 : 360),
      padding: EdgeInsets.all(compact ? 12 : 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(compact ? 16 : 24),
        border: Border.all(color: AppColors.gold, width: compact ? 1 : 2),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D2400), Color(0xFF060E20), Color(0xFF171F33)],
        ),
        boxShadow: const [BoxShadow(color: Color(0x44FFE083), blurRadius: 22, spreadRadius: -4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('${player.overall}', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.gold)),
              const SizedBox(width: 8),
              Text(player.posicaoPrincipal.abbreviation, style: Theme.of(context).textTheme.labelLarge),
              const Spacer(),
              Text('#${player.numeroCamisa ?? 10}'),
            ],
          ),
          SizedBox(height: compact ? 10 : 22),
          Center(child: AppAvatar(label: player.apelido, imageUrl: player.fotoUrl, size: compact ? 64 : 128, highlight: true)),
          SizedBox(height: compact ? 10 : 20),
          Text(player.apelido.toUpperCase(), style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: const [
              _Skill(label: 'RIT', value: 88),
              _Skill(label: 'FIN', value: 82),
              _Skill(label: 'PAS', value: 78),
              _Skill(label: 'DRI', value: 84),
              _Skill(label: 'DEF', value: 52),
              _Skill(label: 'FIS', value: 80),
            ],
          ),
        ],
      ),
    );
  }
}

class MiniPlayerCollectibleCard extends StatelessWidget {
  const MiniPlayerCollectibleCard({required this.player, super.key});

  final Usuario player;

  @override
  Widget build(BuildContext context) => PlayerCollectibleCard(player: player, compact: true);
}

class _Skill extends StatelessWidget {
  const _Skill({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          Text('$value', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.gold)),
        ],
      ),
    );
  }
}
