part of 'bora.dart';

class BuscarGrupoVariablesBuilder {
  String grupoId;

  final FirebaseDataConnect _dataConnect;
  BuscarGrupoVariablesBuilder(this._dataConnect, {required  this.grupoId,});
  Deserializer<BuscarGrupoData> dataDeserializer = (dynamic json)  => BuscarGrupoData.fromJson(jsonDecode(json));
  Serializer<BuscarGrupoVariables> varsSerializer = (BuscarGrupoVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<BuscarGrupoData, BuscarGrupoVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<BuscarGrupoData, BuscarGrupoVariables> ref() {
    BuscarGrupoVariables vars= BuscarGrupoVariables(grupoId: grupoId,);
    return _dataConnect.query("BuscarGrupo", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class BuscarGrupoGrupo {
  final String id;
  final String nome;
  final String descricao;
  final String? fotoUrl;
  final String cidade;
  final String localPadrao;
  final String diaSemana;
  final String horarioPadrao;
  final int duracaoMinutos;
  final int valorMensalCentavos;
  final int valorAvulsoCentavos;
  final int limiteJogadores;
  final bool permiteConvidados;
  final bool exigeAprovacaoExternos;
  final bool permiteRanking;
  final bool permiteEvolucaoCartinha;
  final bool ativo;
  final BuscarGrupoGrupoCriadoPor criadoPor;
  final List<BuscarGrupoGrupoMembros> membros;
  BuscarGrupoGrupo.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  descricao = nativeFromJson<String>(json['descricao']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  cidade = nativeFromJson<String>(json['cidade']),
  localPadrao = nativeFromJson<String>(json['localPadrao']),
  diaSemana = nativeFromJson<String>(json['diaSemana']),
  horarioPadrao = nativeFromJson<String>(json['horarioPadrao']),
  duracaoMinutos = nativeFromJson<int>(json['duracaoMinutos']),
  valorMensalCentavos = nativeFromJson<int>(json['valorMensalCentavos']),
  valorAvulsoCentavos = nativeFromJson<int>(json['valorAvulsoCentavos']),
  limiteJogadores = nativeFromJson<int>(json['limiteJogadores']),
  permiteConvidados = nativeFromJson<bool>(json['permiteConvidados']),
  exigeAprovacaoExternos = nativeFromJson<bool>(json['exigeAprovacaoExternos']),
  permiteRanking = nativeFromJson<bool>(json['permiteRanking']),
  permiteEvolucaoCartinha = nativeFromJson<bool>(json['permiteEvolucaoCartinha']),
  ativo = nativeFromJson<bool>(json['ativo']),
  criadoPor = BuscarGrupoGrupoCriadoPor.fromJson(json['criadoPor']),
  membros = (json['membros'] as List<dynamic>)
        .map((e) => BuscarGrupoGrupoMembros.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarGrupoGrupo otherTyped = other as BuscarGrupoGrupo;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    descricao == otherTyped.descricao && 
    fotoUrl == otherTyped.fotoUrl && 
    cidade == otherTyped.cidade && 
    localPadrao == otherTyped.localPadrao && 
    diaSemana == otherTyped.diaSemana && 
    horarioPadrao == otherTyped.horarioPadrao && 
    duracaoMinutos == otherTyped.duracaoMinutos && 
    valorMensalCentavos == otherTyped.valorMensalCentavos && 
    valorAvulsoCentavos == otherTyped.valorAvulsoCentavos && 
    limiteJogadores == otherTyped.limiteJogadores && 
    permiteConvidados == otherTyped.permiteConvidados && 
    exigeAprovacaoExternos == otherTyped.exigeAprovacaoExternos && 
    permiteRanking == otherTyped.permiteRanking && 
    permiteEvolucaoCartinha == otherTyped.permiteEvolucaoCartinha && 
    ativo == otherTyped.ativo && 
    criadoPor == otherTyped.criadoPor && 
    membros == otherTyped.membros;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, descricao.hashCode, fotoUrl.hashCode, cidade.hashCode, localPadrao.hashCode, diaSemana.hashCode, horarioPadrao.hashCode, duracaoMinutos.hashCode, valorMensalCentavos.hashCode, valorAvulsoCentavos.hashCode, limiteJogadores.hashCode, permiteConvidados.hashCode, exigeAprovacaoExternos.hashCode, permiteRanking.hashCode, permiteEvolucaoCartinha.hashCode, ativo.hashCode, criadoPor.hashCode, membros.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['descricao'] = nativeToJson<String>(descricao);
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['cidade'] = nativeToJson<String>(cidade);
    json['localPadrao'] = nativeToJson<String>(localPadrao);
    json['diaSemana'] = nativeToJson<String>(diaSemana);
    json['horarioPadrao'] = nativeToJson<String>(horarioPadrao);
    json['duracaoMinutos'] = nativeToJson<int>(duracaoMinutos);
    json['valorMensalCentavos'] = nativeToJson<int>(valorMensalCentavos);
    json['valorAvulsoCentavos'] = nativeToJson<int>(valorAvulsoCentavos);
    json['limiteJogadores'] = nativeToJson<int>(limiteJogadores);
    json['permiteConvidados'] = nativeToJson<bool>(permiteConvidados);
    json['exigeAprovacaoExternos'] = nativeToJson<bool>(exigeAprovacaoExternos);
    json['permiteRanking'] = nativeToJson<bool>(permiteRanking);
    json['permiteEvolucaoCartinha'] = nativeToJson<bool>(permiteEvolucaoCartinha);
    json['ativo'] = nativeToJson<bool>(ativo);
    json['criadoPor'] = criadoPor.toJson();
    json['membros'] = membros.map((e) => e.toJson()).toList();
    return json;
  }

  BuscarGrupoGrupo({
    required this.id,
    required this.nome,
    required this.descricao,
    this.fotoUrl,
    required this.cidade,
    required this.localPadrao,
    required this.diaSemana,
    required this.horarioPadrao,
    required this.duracaoMinutos,
    required this.valorMensalCentavos,
    required this.valorAvulsoCentavos,
    required this.limiteJogadores,
    required this.permiteConvidados,
    required this.exigeAprovacaoExternos,
    required this.permiteRanking,
    required this.permiteEvolucaoCartinha,
    required this.ativo,
    required this.criadoPor,
    required this.membros,
  });
}

@immutable
class BuscarGrupoGrupoCriadoPor {
  final String id;
  final String nome;
  final String apelido;
  BuscarGrupoGrupoCriadoPor.fromJson(dynamic json):
  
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

    final BuscarGrupoGrupoCriadoPor otherTyped = other as BuscarGrupoGrupoCriadoPor;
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

  BuscarGrupoGrupoCriadoPor({
    required this.id,
    required this.nome,
    required this.apelido,
  });
}

@immutable
class BuscarGrupoGrupoMembros {
  final String id;
  final String nome;
  final String apelido;
  final String? fotoUrl;
  final String posicaoPrincipal;
  final int overall;
  final String nivelCarta;
  BuscarGrupoGrupoMembros.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  overall = nativeFromJson<int>(json['overall']),
  nivelCarta = nativeFromJson<String>(json['nivelCarta']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarGrupoGrupoMembros otherTyped = other as BuscarGrupoGrupoMembros;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    fotoUrl == otherTyped.fotoUrl && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, apelido.hashCode, fotoUrl.hashCode, posicaoPrincipal.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  BuscarGrupoGrupoMembros({
    required this.id,
    required this.nome,
    required this.apelido,
    this.fotoUrl,
    required this.posicaoPrincipal,
    required this.overall,
    required this.nivelCarta,
  });
}

@immutable
class BuscarGrupoData {
  final BuscarGrupoGrupo? grupo;
  BuscarGrupoData.fromJson(dynamic json):
  
  grupo = json['grupo'] == null ? null : BuscarGrupoGrupo.fromJson(json['grupo']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarGrupoData otherTyped = other as BuscarGrupoData;
    return grupo == otherTyped.grupo;
    
  }
  @override
  int get hashCode => grupo.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (grupo != null) {
      json['grupo'] = grupo!.toJson();
    }
    return json;
  }

  BuscarGrupoData({
    this.grupo,
  });
}

@immutable
class BuscarGrupoVariables {
  final String grupoId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  BuscarGrupoVariables.fromJson(Map<String, dynamic> json):
  
  grupoId = nativeFromJson<String>(json['grupoId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final BuscarGrupoVariables otherTyped = other as BuscarGrupoVariables;
    return grupoId == otherTyped.grupoId;
    
  }
  @override
  int get hashCode => grupoId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['grupoId'] = nativeToJson<String>(grupoId);
    return json;
  }

  BuscarGrupoVariables({
    required this.grupoId,
  });
}

