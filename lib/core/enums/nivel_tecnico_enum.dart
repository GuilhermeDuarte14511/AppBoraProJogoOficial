enum NivelTecnicoEnum { iniciante, regular, bom, muitoBom, diferenciado }

extension NivelTecnicoLabel on NivelTecnicoEnum {
  String get label => switch (this) {
    NivelTecnicoEnum.iniciante => 'Iniciante',
    NivelTecnicoEnum.regular => 'Regular',
    NivelTecnicoEnum.bom => 'Bom',
    NivelTecnicoEnum.muitoBom => 'Muito bom',
    NivelTecnicoEnum.diferenciado => 'Diferenciado',
  };

  String get shortLabel => switch (this) {
    NivelTecnicoEnum.iniciante => 'INICIANTE',
    NivelTecnicoEnum.regular => 'REGULAR',
    NivelTecnicoEnum.bom => 'BOM',
    NivelTecnicoEnum.muitoBom => 'M. BOM',
    NivelTecnicoEnum.diferenciado => 'DIFERENCIADO',
  };

  String get description => switch (this) {
    NivelTecnicoEnum.iniciante => 'Estou começando ou jogo de vez em quando.',
    NivelTecnicoEnum.regular => 'Jogo tranquilo, mas ainda erro uns passes.',
    NivelTecnicoEnum.bom => 'Tenho boa noção, ajudo bastante o time.',
    NivelTecnicoEnum.muitoBom => 'Sou competitivo e costumo decidir jogos.',
    NivelTecnicoEnum.diferenciado =>
      'Sou o cara que a galera escolhe primeiro.',
  };

  int get baseSkill => switch (this) {
    NivelTecnicoEnum.iniciante => 45,
    NivelTecnicoEnum.regular => 58,
    NivelTecnicoEnum.bom => 68,
    NivelTecnicoEnum.muitoBom => 78,
    NivelTecnicoEnum.diferenciado => 86,
  };
}
