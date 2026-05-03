import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../../../cartinhas/domain/services/overall_calculator.dart';

class FirstAccessSkillService {
  const FirstAccessSkillService();

  JogadorSkills suggestSkills({
    required String usuarioId,
    required NivelTecnicoEnum nivelTecnico,
    required PosicaoJogadorEnum posicao,
  }) {
    final values = _suggestedValues(nivelTecnico.baseSkill, posicao);
    return recalculate(
      _skillsFromValues(values, posicao, usuarioId),
      posicao: posicao,
    );
  }

  JogadorSkills updateSkill({
    required JogadorSkills skills,
    required PosicaoJogadorEnum posicao,
    required SkillJogadorEnum skill,
    required int value,
  }) {
    return recalculate(
      skills.atualizarSkill(skill, value.clamp(0, 99)),
      posicao: posicao,
    );
  }

  JogadorSkills recalculate(
    JogadorSkills skills, {
    required PosicaoJogadorEnum posicao,
  }) {
    final overall = OverallCalculator.calculate(
      skills: skills,
      posicao: posicao,
    );
    return skills.copyWith(
      overall: overall,
      nivelCarta: OverallCalculator.cardLevelFor(overall),
    );
  }

  JogadorSkills _skillsFromValues(
    Map<SkillJogadorEnum, int> values,
    PosicaoJogadorEnum posicao,
    String usuarioId,
  ) {
    final isGoleiro = posicao == PosicaoJogadorEnum.goleiro;
    return JogadorSkills(
      id: 'skills-$usuarioId',
      usuarioId: usuarioId,
      ritmo: isGoleiro ? 0 : values[SkillJogadorEnum.ritmo] ?? 0,
      finalizacao: isGoleiro ? 0 : values[SkillJogadorEnum.finalizacao] ?? 0,
      passe: values[SkillJogadorEnum.passe] ?? 0,
      drible: isGoleiro ? 0 : values[SkillJogadorEnum.drible] ?? 0,
      defesa: isGoleiro ? 0 : values[SkillJogadorEnum.defesa] ?? 0,
      fisico: values[SkillJogadorEnum.fisico] ?? 0,
      reflexo: isGoleiro ? values[SkillJogadorEnum.reflexo] ?? 0 : null,
      posicionamento: isGoleiro
          ? values[SkillJogadorEnum.posicionamento] ?? 0
          : null,
      saidaBola: isGoleiro ? values[SkillJogadorEnum.saidaBola] ?? 0 : null,
      agilidade: isGoleiro ? values[SkillJogadorEnum.agilidade] ?? 0 : null,
      overall: 50,
    );
  }

  Map<SkillJogadorEnum, int> _suggestedValues(
    int base,
    PosicaoJogadorEnum posicao,
  ) {
    final values = {
      SkillJogadorEnum.ritmo: base,
      SkillJogadorEnum.finalizacao: base,
      SkillJogadorEnum.passe: base,
      SkillJogadorEnum.drible: base,
      SkillJogadorEnum.defesa: base,
      SkillJogadorEnum.fisico: base,
      SkillJogadorEnum.reflexo: base,
      SkillJogadorEnum.posicionamento: base,
      SkillJogadorEnum.saidaBola: base,
      SkillJogadorEnum.agilidade: base,
    };

    void bump(SkillJogadorEnum skill, int delta) {
      values[skill] = (values[skill]! + delta).clamp(0, 99);
    }

    switch (posicao) {
      case PosicaoJogadorEnum.atacante:
        bump(SkillJogadorEnum.finalizacao, 8);
        bump(SkillJogadorEnum.ritmo, 5);
        bump(SkillJogadorEnum.drible, 5);
        bump(SkillJogadorEnum.defesa, -8);
      case PosicaoJogadorEnum.meia:
        bump(SkillJogadorEnum.passe, 8);
        bump(SkillJogadorEnum.drible, 5);
        bump(SkillJogadorEnum.ritmo, 3);
        bump(SkillJogadorEnum.defesa, -3);
      case PosicaoJogadorEnum.ponta:
        bump(SkillJogadorEnum.ritmo, 8);
        bump(SkillJogadorEnum.drible, 8);
        bump(SkillJogadorEnum.finalizacao, 4);
        bump(SkillJogadorEnum.defesa, -6);
      case PosicaoJogadorEnum.zagueiro:
        bump(SkillJogadorEnum.defesa, 10);
        bump(SkillJogadorEnum.fisico, 6);
        bump(SkillJogadorEnum.passe, 2);
        bump(SkillJogadorEnum.finalizacao, -8);
      case PosicaoJogadorEnum.volante:
        bump(SkillJogadorEnum.defesa, 6);
        bump(SkillJogadorEnum.passe, 5);
        bump(SkillJogadorEnum.fisico, 5);
        bump(SkillJogadorEnum.drible, -2);
      case PosicaoJogadorEnum.lateral:
        bump(SkillJogadorEnum.ritmo, 6);
        bump(SkillJogadorEnum.defesa, 5);
        bump(SkillJogadorEnum.passe, 3);
        bump(SkillJogadorEnum.finalizacao, -5);
      case PosicaoJogadorEnum.goleiro:
        bump(SkillJogadorEnum.reflexo, 10);
        bump(SkillJogadorEnum.posicionamento, 8);
        bump(SkillJogadorEnum.saidaBola, 4);
        bump(SkillJogadorEnum.agilidade, 5);
      case PosicaoJogadorEnum.coringa:
        break;
    }
    return values;
  }
}
