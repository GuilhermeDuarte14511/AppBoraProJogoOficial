import "../../../../core/enums/buscar_partidas_enums.dart";
import '../../domain/entities/partida_publica.dart';

class LocalPartidaModel {
  final String id;
  final String nome;
  final String? endereco;
  final String? bairro;
  final String? cidade;
  final double? latitude;
  final double? longitude;

  const LocalPartidaModel({
    required this.id, required this.nome, this.endereco, this.bairro, this.cidade, this.latitude, this.longitude,
  });

  factory LocalPartidaModel.fromJson(Map<String, dynamic> json) {
    return LocalPartidaModel(
      id: json['id'],
      nome: json['nome'],
      endereco: json['endereco'],
      bairro: json['bairro'],
      cidade: json['cidade'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'endereco': endereco,
      'bairro': bairro,
      'cidade': cidade,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  LocalPartida toEntity() {
    return LocalPartida(
      id: id, nome: nome, endereco: endereco, bairro: bairro, cidade: cidade, latitude: latitude, longitude: longitude,
    );
  }
}

class PartidaBadgeModel {
  final String id;
  final String tipo;
  final String texto;
  final bool destaque;

  const PartidaBadgeModel({required this.id, required this.tipo, required this.texto, required this.destaque});

  factory PartidaBadgeModel.fromJson(Map<String, dynamic> json) {
    return PartidaBadgeModel(
      id: json['id'],
      tipo: json['tipo'],
      texto: json['texto'],
      destaque: json['destaque'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tipo': tipo,
      'texto': texto,
      'destaque': destaque,
    };
  }

  PartidaBadge toEntity() {
    return PartidaBadge(
      id: id,
      tipo: TipoBadgePartidaEnum.fromDataConnectValue(tipo),
      texto: texto,
      destaque: destaque,
    );
  }
}

class PartidaPublicaModel {
  final String id;
  final String titulo;
  final String? descricao;
  final String tipoPartida;
  final String tipoPiso;
  final String periodo;
  final String nivelTecnico;
  final LocalPartidaModel? local;
  final DateTime dataHoraInicio;
  final DateTime? dataHoraFim;
  final int vagasTotais;
  final int vagasOcupadas;
  final double valorPorJogador;
  final double? distanciaKmMock;
  final double? avaliacao;
  final bool destaque;
  final bool patrocinada;
  final bool permiteEntradaDireta;
  final String status;
  final List<PartidaBadgeModel> badges;
  final DateTime createdAt;

  const PartidaPublicaModel({
    required this.id, required this.titulo, this.descricao, required this.tipoPartida, required this.tipoPiso,
    required this.periodo, required this.nivelTecnico, this.local, required this.dataHoraInicio, this.dataHoraFim,
    required this.vagasTotais, required this.vagasOcupadas, required this.valorPorJogador, this.distanciaKmMock,
    this.avaliacao, required this.destaque, required this.patrocinada, required this.permiteEntradaDireta,
    required this.status, required this.badges, required this.createdAt,
  });

  factory PartidaPublicaModel.fromJson(Map<String, dynamic> json) {
    return PartidaPublicaModel(
      id: json['id'],
      titulo: json['titulo'],
      descricao: json['descricao'],
      tipoPartida: json['tipoPartida'],
      tipoPiso: json['tipoPiso'],
      periodo: json['periodo'],
      nivelTecnico: json['nivelTecnico'],
      local: json['local'] != null ? LocalPartidaModel.fromJson(json['local']) : null,
      dataHoraInicio: DateTime.parse(json['dataHoraInicio']),
      dataHoraFim: json['dataHoraFim'] != null ? DateTime.parse(json['dataHoraFim']) : null,
      vagasTotais: json['vagasTotais'],
      vagasOcupadas: json['vagasOcupadas'],
      valorPorJogador: json['valorPorJogador']?.toDouble() ?? 0.0,
      distanciaKmMock: json['distanciaKmMock']?.toDouble(),
      avaliacao: json['avaliacao']?.toDouble(),
      destaque: json['destaque'],
      patrocinada: json['patrocinada'],
      permiteEntradaDireta: json['permiteEntradaDireta'] ?? true,
      status: json['status'],
      badges: (json['badges'] as List?)?.map((e) => PartidaBadgeModel.fromJson(e)).toList() ?? [],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'tipoPartida': tipoPartida,
      'tipoPiso': tipoPiso,
      'periodo': periodo,
      'nivelTecnico': nivelTecnico,
      'local': local?.toJson(),
      'dataHoraInicio': dataHoraInicio.toIso8601String(),
      'dataHoraFim': dataHoraFim?.toIso8601String(),
      'vagasTotais': vagasTotais,
      'vagasOcupadas': vagasOcupadas,
      'valorPorJogador': valorPorJogador,
      'distanciaKmMock': distanciaKmMock,
      'avaliacao': avaliacao,
      'destaque': destaque,
      'patrocinada': patrocinada,
      'permiteEntradaDireta': permiteEntradaDireta,
      'status': status,
      'badges': badges.map((e) => e.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  PartidaPublica toEntity() {
    return PartidaPublica(
      id: id,
      titulo: titulo,
      descricao: descricao,
      tipoPartida: TipoPartidaEnum.fromDataConnectValue(tipoPartida),
      tipoPiso: TipoPisoEnum.fromDataConnectValue(tipoPiso),
      periodo: PeriodoPartidaEnum.fromDataConnectValue(periodo),
      nivelTecnico: NivelTecnicoPartidaEnum.fromDataConnectValue(nivelTecnico),
      local: local?.toEntity() ?? const LocalPartida(id: '', nome: 'Sem Local'),
      dataHoraInicio: dataHoraInicio,
      dataHoraFim: dataHoraFim,
      vagasTotais: vagasTotais,
      vagasOcupadas: vagasOcupadas,
      valorPorJogador: Money(valorPorJogador),
      distanciaKm: distanciaKmMock ?? 0.0,
      avaliacao: avaliacao,
      destaque: destaque,
      patrocinada: patrocinada,
      permiteEntradaDireta: permiteEntradaDireta,
      status: StatusPartidaPublicaEnum.fromDataConnectValue(status),
      badges: badges.map((e) => e.toEntity()).toList(),
      createdAt: createdAt,
    );
  }
}