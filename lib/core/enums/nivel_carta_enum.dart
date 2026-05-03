enum NivelCartaEnum { bronze, prata, ouro, especial, lendario }

extension NivelCartaLabel on NivelCartaEnum {
  String get label => switch (this) {
    NivelCartaEnum.bronze => 'Bronze',
    NivelCartaEnum.prata => 'Prata',
    NivelCartaEnum.ouro => 'Ouro',
    NivelCartaEnum.especial => 'Especial',
    NivelCartaEnum.lendario => 'Lendário',
  };
}
