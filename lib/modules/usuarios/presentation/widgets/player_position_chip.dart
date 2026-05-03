import 'package:flutter/material.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/widgets/app_badge.dart';

class PlayerPositionChip extends StatelessWidget {
  const PlayerPositionChip({required this.position, super.key});

  final PosicaoJogadorEnum position;

  @override
  Widget build(BuildContext context) {
    return AppBadge(label: position.abbreviation);
  }
}
