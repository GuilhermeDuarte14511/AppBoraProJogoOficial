part of 'bora.dart';

class BuscarPartidasPublicasVariablesBuilder {
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
  BuscarPartidasPublicasVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  BuscarPartidasPublicasVariablesBuilder(this._dataConnect, );
  Deserializer<BuscarPartidasPublicasData> dataDeserializer = (dynamic json)  => BuscarPartidasPublicasData.fromJson(jsonDecode(json));
  Serializer<BuscarPartidasPublicasVariables> varsSerializer = (BuscarPartidasPublicasVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<BuscarPartidasPublicasData, BuscarPartidasPublicasVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<BuscarPartidasPublicasData, BuscarPartidasPublicasVariables> ref() {
    BuscarPartidasPublicasVariables vars= BuscarPartidasPublicasVariables(limit: _limit,);
    return _dataConnect.query("BuscarPartidasPublicas", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class BuscarPartidasPublicasPartidasPublicas {
  final String id;
  final String titulo;
  final String? descricao;
  final String tipoPartida;
  final String tipoPiso;
  final String periodo;
  final String nivelTecnico;
  final Timestamp dataHoraInicio;
  final Timestamp? dataHoraFim;
  final int vagasTotais;
  final int vagasOcupadas;
  final double valorPorJogador;
  final double? distanciaKmMock;
  final double? avaliacao;
  final bool destaque;
  final bool patrocinada;
  final bool permiteEntradaDireta;
  final String status;
  final Timestamp createdAt;
  BuscarPartidasPublicasPartidasPublicas.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  titulo = nativeFromJson<String>(json['titulo']),
  descricao = json['descricao'] == null ? null : nativeFromJson<String>(json['descricao']),
  tipoPartida = nativeFromJson<String>(json['tipoPartida']),
  tipoPiso = nativeFromJson<String>(json['tipoPiso']),
  periodo = nativeFromJson<String>(json['periodo']),
  nivelTecnico = nativeFromJson<String>(json['nivelTecnico']),
  dataHoraInicio = Timestamp.fromJson(json['dataHoraInicio']),
  dataHoraFim = json['dataHoraFim'] == null ? null : Timestamp.fromJson(json['dataHoraFim']),
  vagasTotais = nativeFromJson<int>(json['vagasTotais']),
  vagasOcupadas = nativeFromJson<int>(json['vagasOcupadas']),
  valorPorJogador = nativeFromJson<double>(json['valorPorJogador']),
  distanciaKmMock = json['distanciaKmMock'] == null ? null : nativeFromJson<double>(json['distanciaKmMock']),
  avaliacao = json['avaliacao'] == null ? null : nativeFromJson<double>(json['avaliacao']),
  destaque = nativeFromJson<bool>(json['destaque']),
  patrocinada = nativeFromJson<bool>(json['patrocinada']),
  permiteEntradaDireta = nativeFromJson<bool>(json['permiteEntradaDireta']),
  status = nativeFromJson<String>(json['status']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarPartidasPublicasPartidasPublicas otherTyped = other as BuscarPartidasPublicasPartidasPublicas;
    return id == otherTyped.id && 
    titulo == otherTyped.titulo && 
    descricao == otherTyped.descricao && 
    tipoPartida == otherTyped.tipoPartida && 
    tipoPiso == otherTyped.tipoPiso && 
    periodo == otherTyped.periodo && 
    nivelTecnico == otherTyped.nivelTecnico && 
    dataHoraInicio == otherTyped.dataHoraInicio && 
    dataHoraFim == otherTyped.dataHoraFim && 
    vagasTotais == otherTyped.vagasTotais && 
    vagasOcupadas == otherTyped.vagasOcupadas && 
    valorPorJogador == otherTyped.valorPorJogador && 
    distanciaKmMock == otherTyped.distanciaKmMock && 
    avaliacao == otherTyped.avaliacao && 
    destaque == otherTyped.destaque && 
    patrocinada == otherTyped.patrocinada && 
    permiteEntradaDireta == otherTyped.permiteEntradaDireta && 
    status == otherTyped.status && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, titulo.hashCode, descricao.hashCode, tipoPartida.hashCode, tipoPiso.hashCode, periodo.hashCode, nivelTecnico.hashCode, dataHoraInicio.hashCode, dataHoraFim.hashCode, vagasTotais.hashCode, vagasOcupadas.hashCode, valorPorJogador.hashCode, distanciaKmMock.hashCode, avaliacao.hashCode, destaque.hashCode, patrocinada.hashCode, permiteEntradaDireta.hashCode, status.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['titulo'] = nativeToJson<String>(titulo);
    if (descricao != null) {
      json['descricao'] = nativeToJson<String?>(descricao);
    }
    json['tipoPartida'] = nativeToJson<String>(tipoPartida);
    json['tipoPiso'] = nativeToJson<String>(tipoPiso);
    json['periodo'] = nativeToJson<String>(periodo);
    json['nivelTecnico'] = nativeToJson<String>(nivelTecnico);
    json['dataHoraInicio'] = dataHoraInicio.toJson();
    if (dataHoraFim != null) {
      json['dataHoraFim'] = dataHoraFim!.toJson();
    }
    json['vagasTotais'] = nativeToJson<int>(vagasTotais);
    json['vagasOcupadas'] = nativeToJson<int>(vagasOcupadas);
    json['valorPorJogador'] = nativeToJson<double>(valorPorJogador);
    if (distanciaKmMock != null) {
      json['distanciaKmMock'] = nativeToJson<double?>(distanciaKmMock);
    }
    if (avaliacao != null) {
      json['avaliacao'] = nativeToJson<double?>(avaliacao);
    }
    json['destaque'] = nativeToJson<bool>(destaque);
    json['patrocinada'] = nativeToJson<bool>(patrocinada);
    json['permiteEntradaDireta'] = nativeToJson<bool>(permiteEntradaDireta);
    json['status'] = nativeToJson<String>(status);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  BuscarPartidasPublicasPartidasPublicas({
    required this.id,
    required this.titulo,
    this.descricao,
    required this.tipoPartida,
    required this.tipoPiso,
    required this.periodo,
    required this.nivelTecnico,
    required this.dataHoraInicio,
    this.dataHoraFim,
    required this.vagasTotais,
    required this.vagasOcupadas,
    required this.valorPorJogador,
    this.distanciaKmMock,
    this.avaliacao,
    required this.destaque,
    required this.patrocinada,
    required this.permiteEntradaDireta,
    required this.status,
    required this.createdAt,
  });
}

@immutable
class BuscarPartidasPublicasData {
  final List<BuscarPartidasPublicasPartidasPublicas> partidasPublicas;
  BuscarPartidasPublicasData.fromJson(dynamic json):
  
  partidasPublicas = (json['partidasPublicas'] as List<dynamic>)
        .map((e) => BuscarPartidasPublicasPartidasPublicas.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarPartidasPublicasData otherTyped = other as BuscarPartidasPublicasData;
    return partidasPublicas == otherTyped.partidasPublicas;
    
  }
  @override
  int get hashCode => partidasPublicas.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidasPublicas'] = partidasPublicas.map((e) => e.toJson()).toList();
    return json;
  }

  BuscarPartidasPublicasData({
    required this.partidasPublicas,
  });
}

@immutable
class BuscarPartidasPublicasVariables {
  late final Optional<int>limit;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  BuscarPartidasPublicasVariables.fromJson(Map<String, dynamic> json) {
  
  
    limit = Optional.optional(nativeFromJson, nativeToJson);
    limit.value = json['limit'] == null ? null : nativeFromJson<int>(json['limit']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarPartidasPublicasVariables otherTyped = other as BuscarPartidasPublicasVariables;
    return limit == otherTyped.limit;
    
  }
  @override
  int get hashCode => limit.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    return json;
  }

  BuscarPartidasPublicasVariables({
    required this.limit,
  });
}

