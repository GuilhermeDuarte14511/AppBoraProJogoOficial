enum PosicaoJogadorEnum {
  goleiro,
  zagueiro,
  lateral,
  volante,
  meia,
  ponta,
  atacante,
  coringa,
}

extension PosicaoJogadorLabel on PosicaoJogadorEnum {
  String get label => switch (this) {
    PosicaoJogadorEnum.goleiro => 'Goleiro',
    PosicaoJogadorEnum.zagueiro => 'Zagueiro',
    PosicaoJogadorEnum.lateral => 'Lateral',
    PosicaoJogadorEnum.volante => 'Volante',
    PosicaoJogadorEnum.meia => 'Meia',
    PosicaoJogadorEnum.ponta => 'Ponta',
    PosicaoJogadorEnum.atacante => 'Atacante',
    PosicaoJogadorEnum.coringa => 'Coringa',
  };

  String get abbreviation => switch (this) {
    PosicaoJogadorEnum.goleiro => 'GOL',
    PosicaoJogadorEnum.zagueiro => 'ZAG',
    PosicaoJogadorEnum.lateral => 'LAT',
    PosicaoJogadorEnum.volante => 'VOL',
    PosicaoJogadorEnum.meia => 'MEI',
    PosicaoJogadorEnum.ponta => 'PON',
    PosicaoJogadorEnum.atacante => 'ATA',
    PosicaoJogadorEnum.coringa => 'COR',
  };
}
