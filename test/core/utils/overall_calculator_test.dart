import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/core/enums/nivel_carta_enum.dart';
import 'package:bora_jogo/core/enums/posicao_jogador_enum.dart';
import 'package:bora_jogo/modules/cartinhas/domain/entities/jogador_skills.dart';
import 'package:bora_jogo/modules/cartinhas/domain/services/overall_calculator.dart';

void main() {
  group('OverallCalculator', () {
    test(
      'calcula overall de atacante com maior peso para finalizacao, ritmo e drible',
      () {
        final skills = JogadorSkills(
          id: 'skills-1',
          usuarioId: 'user-1',
          ritmo: 88,
          finalizacao: 92,
          passe: 74,
          drible: 86,
          defesa: 40,
          fisico: 78,
          reflexo: 50,
          posicionamento: 72,
          saidaBola: 55,
          agilidade: 84,
          overall: 0,
          nivelCarta: NivelCartaEnum.bronze,
          updatedAt: null,
        );

        final overall = OverallCalculator.calculate(
          skills: skills,
          posicao: PosicaoJogadorEnum.atacante,
        );

        expect(overall, 82);
        expect(OverallCalculator.cardLevelFor(overall), NivelCartaEnum.ouro);
      },
    );

    test(
      'calcula overall de goleiro priorizando reflexo, posicionamento e agilidade',
      () {
        final skills = JogadorSkills(
          id: 'skills-2',
          usuarioId: 'user-2',
          ritmo: 45,
          finalizacao: 20,
          passe: 72,
          drible: 55,
          defesa: 78,
          fisico: 80,
          reflexo: 91,
          posicionamento: 88,
          saidaBola: 76,
          agilidade: 84,
          overall: 0,
          nivelCarta: NivelCartaEnum.bronze,
          updatedAt: null,
        );

        final overall = OverallCalculator.calculate(
          skills: skills,
          posicao: PosicaoJogadorEnum.goleiro,
        );

        expect(overall, 84);
        expect(OverallCalculator.cardLevelFor(overall), NivelCartaEnum.ouro);
      },
    );
  });
}
