import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../entities/jogador_skills.dart';

class OverallCalculator {
  const OverallCalculator._();

  static int calculate({
    required JogadorSkills skills,
    required PosicaoJogadorEnum posicao,
  }) {
    final weights = _weightsFor(posicao);
    final weightedSum = weights.entries.fold<double>(0, (sum, entry) {
      return sum + _skillValue(skills, entry.key) * entry.value;
    });
    final totalWeight = weights.values.fold<double>(
      0,
      (sum, weight) => sum + weight,
    );
    return (weightedSum / totalWeight).round().clamp(0, 99);
  }

  static NivelCartaEnum cardLevelFor(int overall) {
    if (overall >= 93) return NivelCartaEnum.lendario;
    if (overall >= 85) return NivelCartaEnum.especial;
    if (overall >= 75) return NivelCartaEnum.ouro;
    if (overall >= 60) return NivelCartaEnum.prata;
    return NivelCartaEnum.bronze;
  }

  static Map<_SkillKey, double> _weightsFor(PosicaoJogadorEnum posicao) {
    return switch (posicao) {
      PosicaoJogadorEnum.goleiro => {
        _SkillKey.reflexo: 3,
        _SkillKey.posicionamento: 3,
        _SkillKey.agilidade: 2,
        _SkillKey.saidaBola: 1.5,
        _SkillKey.passe: 1,
        _SkillKey.fisico: 1,
      },
      PosicaoJogadorEnum.zagueiro ||
      PosicaoJogadorEnum.lateral ||
      PosicaoJogadorEnum.volante => {
        _SkillKey.defesa: 3,
        _SkillKey.fisico: 2,
        _SkillKey.passe: 1.5,
        _SkillKey.ritmo: 1.5,
        _SkillKey.drible: 0.75,
        _SkillKey.finalizacao: 0.5,
      },
      PosicaoJogadorEnum.meia ||
      PosicaoJogadorEnum.ponta ||
      PosicaoJogadorEnum.coringa => {
        _SkillKey.passe: 2.5,
        _SkillKey.drible: 2,
        _SkillKey.ritmo: 1.5,
        _SkillKey.finalizacao: 1.5,
        _SkillKey.fisico: 1,
        _SkillKey.defesa: 0.75,
      },
      PosicaoJogadorEnum.atacante => {
        _SkillKey.finalizacao: 3,
        _SkillKey.ritmo: 2,
        _SkillKey.drible: 2,
        _SkillKey.passe: 1.25,
        _SkillKey.fisico: 1.25,
        _SkillKey.defesa: 0.75,
      },
    };
  }

  static int _skillValue(JogadorSkills skills, _SkillKey key) {
    return switch (key) {
      _SkillKey.ritmo => skills.ritmo.value,
      _SkillKey.finalizacao => skills.finalizacao.value,
      _SkillKey.passe => skills.passe.value,
      _SkillKey.drible => skills.drible.value,
      _SkillKey.defesa => skills.defesa.value,
      _SkillKey.fisico => skills.fisico.value,
      _SkillKey.reflexo => skills.reflexo?.value ?? 0,
      _SkillKey.posicionamento => skills.posicionamento?.value ?? 0,
      _SkillKey.saidaBola => skills.saidaBola?.value ?? 0,
      _SkillKey.agilidade => skills.agilidade?.value ?? 0,
    };
  }
}

enum _SkillKey {
  ritmo,
  finalizacao,
  passe,
  drible,
  defesa,
  fisico,
  reflexo,
  posicionamento,
  saidaBola,
  agilidade,
}
