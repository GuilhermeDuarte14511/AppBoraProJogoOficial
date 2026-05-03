import 'package:flutter/material.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../modules/cartinhas/presentation/widgets/player_overall_badge.dart';
import '../../domain/entities/usuario.dart';

class PlayerCardCompact extends StatelessWidget {
  const PlayerCardCompact({required this.player, this.trailing, super.key});

  final Usuario player;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: AppAvatar(label: player.apelido, imageUrl: player.fotoUrl, highlight: player.overall >= 82),
      title: Text(player.apelido, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(player.posicaoPrincipal.label),
      trailing: trailing ?? PlayerOverallBadge(overall: player.overall),
    );
  }
}
