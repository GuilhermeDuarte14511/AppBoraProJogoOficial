enum TipoJogadorEnum { mensalista, avulso, organizador }

extension TipoJogadorLabel on TipoJogadorEnum {
  String get label => switch (this) {
    TipoJogadorEnum.mensalista => 'Mensalista',
    TipoJogadorEnum.avulso => 'Avulso',
    TipoJogadorEnum.organizador => 'Organizador',
  };

  String get description => switch (this) {
    TipoJogadorEnum.mensalista => 'Participo de peladas fixas e recorrentes.',
    TipoJogadorEnum.avulso => 'Jogo quando aparece oportunidade.',
    TipoJogadorEnum.organizador =>
      'Crio grupos, gerencio jogadores e partidas.',
  };
}
