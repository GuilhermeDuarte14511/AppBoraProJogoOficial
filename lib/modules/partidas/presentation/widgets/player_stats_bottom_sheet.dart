import 'package:flutter/material.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../modules/usuarios/domain/entities/usuario.dart';
import '../../../../modules/usuarios/presentation/widgets/player_card_compact.dart';
import 'rating_slider.dart';
import 'stat_counter.dart';

class PlayerStatsBottomSheet extends StatelessWidget {
  const PlayerStatsBottomSheet({required this.player, super.key});

  final Usuario player;

  @override
  Widget build(BuildContext context) {
    final isGoalkeeper = player.posicaoPrincipal == PosicaoJogadorEnum.goleiro;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        PlayerCardCompact(player: player),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: StatCounter(label: isGoalkeeper ? 'Gols sofridos' : 'Gols', value: isGoalkeeper ? 1 : 2)),
            const SizedBox(width: 10),
            Expanded(child: StatCounter(label: isGoalkeeper ? 'Defesas' : 'Assist.', value: 1)),
          ],
        ),
        const SizedBox(height: 16),
        const RatingSlider(value: 8.5),
        SwitchListTile(value: false, onChanged: (_) {}, title: const Text('Cartão amarelo')),
        SwitchListTile(value: false, onChanged: (_) {}, title: const Text('Cartão vermelho')),
        SwitchListTile(value: false, onChanged: (_) {}, title: const Text('Melhor da partida')),
        if (!isGoalkeeper) SwitchListTile(value: false, onChanged: (_) {}, title: const Text('Destaque ofensivo')),
        const SizedBox(height: 16),
        AppButton(label: 'Salvar jogador', onPressed: () => Navigator.pop(context)),
        const SizedBox(height: 8),
        AppButton(label: 'Limpar dados', isSecondary: true, onPressed: () {}),
      ],
    );
  }
}
