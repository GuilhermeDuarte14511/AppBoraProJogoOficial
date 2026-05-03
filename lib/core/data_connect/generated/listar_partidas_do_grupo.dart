part of 'bora.dart';

class ListarPartidasDoGrupoVariablesBuilder {
  String grupoId;

  final FirebaseDataConnect _dataConnect;
  ListarPartidasDoGrupoVariablesBuilder(this._dataConnect, {required  this.grupoId,});
  Deserializer<ListarPartidasDoGrupoData> dataDeserializer = (dynamic json)  => ListarPartidasDoGrupoData.fromJson(jsonDecode(json));
  Serializer<ListarPartidasDoGrupoVariables> varsSerializer = (ListarPartidasDoGrupoVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListarPartidasDoGrupoData, ListarPartidasDoGrupoVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListarPartidasDoGrupoData, ListarPartidasDoGrupoVariables> ref() {
    ListarPartidasDoGrupoVariables vars= ListarPartidasDoGrupoVariables(grupoId: grupoId,);
    return _dataConnect.query("ListarPartidasDoGrupo", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListarPartidasDoGrupoPartidas {
  final String id;
  final String titulo;
  final String descricao;
  final Timestamp dataHoraInicio;
  final Timestamp dataHoraFim;
  final String local;
  final String tipo;
  final String status;
  final int limiteJogadores;
  final int valorAvulsoCentavos;
  final bool contabilizaRanking;
  final bool permiteEvolucaoOverall;
  final ListarPartidasDoGrupoPartidasCriadaPor criadaPor;
  ListarPartidasDoGrupoPartidas.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  titulo = nativeFromJson<String>(json['titulo']),
  descricao = nativeFromJson<String>(json['descricao']),
  dataHoraInicio = Timestamp.fromJson(json['dataHoraInicio']),
  dataHoraFim = Timestamp.fromJson(json['dataHoraFim']),
  local = nativeFromJson<String>(json['local']),
  tipo = nativeFromJson<String>(json['tipo']),
  status = nativeFromJson<String>(json['status']),
  limiteJogadores = nativeFromJson<int>(json['limiteJogadores']),
  valorAvulsoCentavos = nativeFromJson<int>(json['valorAvulsoCentavos']),
  contabilizaRanking = nativeFromJson<bool>(json['contabilizaRanking']),
  permiteEvolucaoOverall = nativeFromJson<bool>(json['permiteEvolucaoOverall']),
  criadaPor = ListarPartidasDoGrupoPartidasCriadaPor.fromJson(json['criadaPor']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarPartidasDoGrupoPartidas otherTyped = other as ListarPartidasDoGrupoPartidas;
    return id == otherTyped.id && 
    titulo == otherTyped.titulo && 
    descricao == otherTyped.descricao && 
    dataHoraInicio == otherTyped.dataHoraInicio && 
    dataHoraFim == otherTyped.dataHoraFim && 
    local == otherTyped.local && 
    tipo == otherTyped.tipo && 
    status == otherTyped.status && 
    limiteJogadores == otherTyped.limiteJogadores && 
    valorAvulsoCentavos == otherTyped.valorAvulsoCentavos && 
    contabilizaRanking == otherTyped.contabilizaRanking && 
    permiteEvolucaoOverall == otherTyped.permiteEvolucaoOverall && 
    criadaPor == otherTyped.criadaPor;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, titulo.hashCode, descricao.hashCode, dataHoraInicio.hashCode, dataHoraFim.hashCode, local.hashCode, tipo.hashCode, status.hashCode, limiteJogadores.hashCode, valorAvulsoCentavos.hashCode, contabilizaRanking.hashCode, permiteEvolucaoOverall.hashCode, criadaPor.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['titulo'] = nativeToJson<String>(titulo);
    json['descricao'] = nativeToJson<String>(descricao);
    json['dataHoraInicio'] = dataHoraInicio.toJson();
    json['dataHoraFim'] = dataHoraFim.toJson();
    json['local'] = nativeToJson<String>(local);
    json['tipo'] = nativeToJson<String>(tipo);
    json['status'] = nativeToJson<String>(status);
    json['limiteJogadores'] = nativeToJson<int>(limiteJogadores);
    json['valorAvulsoCentavos'] = nativeToJson<int>(valorAvulsoCentavos);
    json['contabilizaRanking'] = nativeToJson<bool>(contabilizaRanking);
    json['permiteEvolucaoOverall'] = nativeToJson<bool>(permiteEvolucaoOverall);
    json['criadaPor'] = criadaPor.toJson();
    return json;
  }

  ListarPartidasDoGrupoPartidas({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.dataHoraInicio,
    required this.dataHoraFim,
    required this.local,
    required this.tipo,
    required this.status,
    required this.limiteJogadores,
    required this.valorAvulsoCentavos,
    required this.contabilizaRanking,
    required this.permiteEvolucaoOverall,
    required this.criadaPor,
  });
}

@immutable
class ListarPartidasDoGrupoPartidasCriadaPor {
  final String id;
  final String nome;
  final String apelido;
  ListarPartidasDoGrupoPartidasCriadaPor.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarPartidasDoGrupoPartidasCriadaPor otherTyped = other as ListarPartidasDoGrupoPartidasCriadaPor;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    apelido == otherTyped.apelido;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, apelido.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    return json;
  }

  ListarPartidasDoGrupoPartidasCriadaPor({
    required this.id,
    required this.nome,
    required this.apelido,
  });
}

@immutable
class ListarPartidasDoGrupoData {
  final List<ListarPartidasDoGrupoPartidas> partidas;
  ListarPartidasDoGrupoData.fromJson(dynamic json):
  
  partidas = (json['partidas'] as List<dynamic>)
        .map((e) => ListarPartidasDoGrupoPartidas.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarPartidasDoGrupoData otherTyped = other as ListarPartidasDoGrupoData;
    return partidas == otherTyped.partidas;
    
  }
  @override
  int get hashCode => partidas.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidas'] = partidas.map((e) => e.toJson()).toList();
    return json;
  }

  ListarPartidasDoGrupoData({
    required this.partidas,
  });
}

@immutable
class ListarPartidasDoGrupoVariables {
  final String grupoId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListarPartidasDoGrupoVariables.fromJson(Map<String, dynamic> json):
  
  grupoId = nativeFromJson<String>(json['grupoId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarPartidasDoGrupoVariables otherTyped = other as ListarPartidasDoGrupoVariables;
    return grupoId == otherTyped.grupoId;
    
  }
  @override
  int get hashCode => grupoId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['grupoId'] = nativeToJson<String>(grupoId);
    return json;
  }

  ListarPartidasDoGrupoVariables({
    required this.grupoId,
  });
}

