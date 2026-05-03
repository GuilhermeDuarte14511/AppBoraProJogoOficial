enum PeDominanteEnum { direito, esquerdo, ambos }

extension PeDominanteLabel on PeDominanteEnum {
  String get label => switch (this) {
    PeDominanteEnum.direito => 'Direito',
    PeDominanteEnum.esquerdo => 'Esquerdo',
    PeDominanteEnum.ambos => 'Ambos',
  };
}
