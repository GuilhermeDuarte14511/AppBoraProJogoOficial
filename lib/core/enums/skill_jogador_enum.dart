enum SkillJogadorEnum {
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

extension SkillJogadorLabel on SkillJogadorEnum {
  String get label => switch (this) {
    SkillJogadorEnum.ritmo => 'Ritmo',
    SkillJogadorEnum.finalizacao => 'Finalização',
    SkillJogadorEnum.passe => 'Passe',
    SkillJogadorEnum.drible => 'Drible',
    SkillJogadorEnum.defesa => 'Defesa',
    SkillJogadorEnum.fisico => 'Físico',
    SkillJogadorEnum.reflexo => 'Reflexo',
    SkillJogadorEnum.posicionamento => 'Posicionamento',
    SkillJogadorEnum.saidaBola => 'Saída de bola',
    SkillJogadorEnum.agilidade => 'Agilidade',
  };

  String get abbreviation => switch (this) {
    SkillJogadorEnum.ritmo => 'RIT',
    SkillJogadorEnum.finalizacao => 'FIN',
    SkillJogadorEnum.passe => 'PAS',
    SkillJogadorEnum.drible => 'DRI',
    SkillJogadorEnum.defesa => 'DEF',
    SkillJogadorEnum.fisico => 'FIS',
    SkillJogadorEnum.reflexo => 'REF',
    SkillJogadorEnum.posicionamento => 'POS',
    SkillJogadorEnum.saidaBola => 'SAÍ',
    SkillJogadorEnum.agilidade => 'AGI',
  };
}
