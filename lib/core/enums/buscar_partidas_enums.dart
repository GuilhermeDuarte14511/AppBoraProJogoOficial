
enum TipoPartidaEnum { avulsa, mensal, campeonato;
  String get dataConnectValue => name.toUpperCase();
  static TipoPartidaEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => avulsa);
  String get label {
    switch (this) {
      case avulsa: return 'Avulsa';
      case mensal: return 'Mensalista';
      case campeonato: return 'Campeonato';
    }
  }
}

enum TipoPisoEnum { gramado, society, futsal, areia;
  String get dataConnectValue => name.toUpperCase();
  static TipoPisoEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => society);
  String get label {
    switch(this) {
      case gramado: return 'Gramado';
      case society: return 'Society';
      case futsal: return 'Futsal';
      case areia: return 'Areia';
    }
  }
}

enum PeriodoPartidaEnum { manha, tarde, noite;
  String get dataConnectValue => name.toUpperCase().replaceAll('Ã', 'A');
  static PeriodoPartidaEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => noite);
  String get label {
    switch(this) {
      case manha: return 'Manhã';
      case tarde: return 'Tarde';
      case noite: return 'Noite';
    }
  }
}

enum NivelTecnicoPartidaEnum { iniciante, amador, intermediario, avancado, diferenciado;
  String get dataConnectValue => name.toUpperCase();
  static NivelTecnicoPartidaEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => amador);
  String get label {
    switch(this) {
      case iniciante: return 'Iniciante';
      case amador: return 'Amador';
      case intermediario: return 'Intermediário';
      case avancado: return 'Avançado';
      case diferenciado: return 'Diferenciado';
    }
  }
}

enum StatusPartidaPublicaEnum { aberta, poucasVagas, cheia, encerrada, cancelada;
  String get dataConnectValue {
    if (this == poucasVagas) return 'POUCAS_VAGAS';
    return name.toUpperCase();
  }
  static StatusPartidaPublicaEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => aberta);
}

enum TipoBadgePartidaEnum { vagasAbertas, restamVagas, destaque, patrocinada, distancia, avaliacao, gratis, ultimaVaga;
  String get dataConnectValue {
    switch(this) {
      case vagasAbertas: return 'VAGAS_ABERTAS';
      case restamVagas: return 'RESTAM_VAGAS';
      case ultimaVaga: return 'ULTIMA_VAGA';
      default: return name.toUpperCase();
    }
  }
  static TipoBadgePartidaEnum fromDataConnectValue(String val) => values.firstWhere((e) => e.dataConnectValue == val, orElse: () => destaque);
}

enum OrdenacaoPartidaEnum { proximidade, menorPreco, maiorAvaliacao, horarioMaisProximo, maisVagas }
