import 'package:flutter/material.dart';

import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import 'player_card_preview.dart';

class PlayerCardReveal extends StatelessWidget {
  const PlayerCardReveal({required this.cartinha, super.key});

  final CartinhaJogador cartinha;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: .78, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: PlayerCardPreview(
        name: cartinha.nomeExibicao,
        position: cartinha.posicao,
        overall: cartinha.overall.value,
        level: cartinha.nivelCarta,
        large: true,
        skills: cartinha.isGoleiro
            ? cartinha.skills.skillsGoleiro.map(
                (key, value) => MapEntry(key, value.value),
              )
            : cartinha.skills.skillsLinha.map(
                (key, value) => MapEntry(key, value.value),
              ),
      ),
    );
  }
}
