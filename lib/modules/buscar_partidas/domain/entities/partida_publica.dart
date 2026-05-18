import "../../../../core/enums/buscar_partidas_enums.dart";

class Money {
  final double value;
  const Money(this.value);
}

class LocalPartida {
  final String id;
  final String nome;
  final String? endereco;
  final String? bairro;
  final String? cidade;
  final double? latitude;
  final double? longitude;

  const LocalPartida({
    required this.id, required this.nome, this.endereco, this.bairro, this.cidade, this.latitude, this.longitude,
  });

  String get nomeExibicao => nome;
  String get enderecoCompleto => [endereco, bairro, cidade].where((e) => e != null).join(', ');
}

class PartidaBadge {
  final String id;
  final TipoBadgePartidaEnum tipo;
  final String texto;
  final bool destaque;

  const PartidaBadge({required this.id, required this.tipo, required this.texto, required this.destaque});
}

class PartidaPublica {
  final String id;
  final String titulo;
  final String? descricao;
  final TipoPartidaEnum tipoPartida;
  final TipoPisoEnum tipoPiso;
  final PeriodoPartidaEnum periodo;
  final NivelTecnicoPartidaEnum nivelTecnico;
  final LocalPartida local;
  final DateTime dataHoraInicio;
  final DateTime? dataHoraFim;
  final int vagasTotais;
  final int vagasOcupadas;
  final Money valorPorJogador;
  final double distanciaKm;
  final double? avaliacao;
  final bool destaque;
  final bool patrocinada;
  final bool permiteEntradaDireta;
  final StatusPartidaPublicaEnum status;
  final List<PartidaBadge> badges;
  final DateTime createdAt;

  const PartidaPublica({
    required this.id, required this.titulo, this.descricao, required this.tipoPartida, required this.tipoPiso,
    required this.periodo, required this.nivelTecnico, required this.local, required this.dataHoraInicio,
    this.dataHoraFim, required this.vagasTotais, required this.vagasOcupadas, required this.valorPorJogador,
    required this.distanciaKm, this.avaliacao, required this.destaque, required this.patrocinada,
    required this.permiteEntradaDireta, required this.status, required this.badges, required this.createdAt,
  });

  int get vagasDisponiveis => vagasTotais - vagasOcupadas;
  bool get temVagas => vagasDisponiveis > 0;
  bool get estaCheia => vagasOcupadas >= vagasTotais;
  bool get gratuita => valorPorJogador.value == 0;
  
  bool get aconteceHoje {
    final now = DateTime.now();
    return dataHoraInicio.year == now.year && dataHoraInicio.month == now.month && dataHoraInicio.day == now.day;
  }
  
  bool get aconteceAmanha {
    final now = DateTime.now().add(const Duration(days: 1));
    return dataHoraInicio.year == now.year && dataHoraInicio.month == now.month && dataHoraInicio.day == now.day;
  }
  
  bool get isCampeonato => tipoPartida == TipoPartidaEnum.campeonato;
  bool get isAvulsa => tipoPartida == TipoPartidaEnum.avulsa;
  bool get isMensal => tipoPartida == TipoPartidaEnum.mensal;
  
  String get textoVagas => estaCheia ? 'Esgotado' : ' vagas';
  String get textoDistancia => 'a  km';
  String get textoValor => gratuita ? 'Grátis' : 'R\$ ';
  String get textoHorario => ':';
}