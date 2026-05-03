part of 'bora.dart';

class ListarRankingBasicoVariablesBuilder {
  String grupoId;
  Optional<int> _limite = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  ListarRankingBasicoVariablesBuilder limite(int? t) {
   _limite.value = t;
   return this;
  }

  ListarRankingBasicoVariablesBuilder(this._dataConnect, {required  this.grupoId,});
  Deserializer<ListarRankingBasicoData> dataDeserializer = (dynamic json)  => ListarRankingBasicoData.fromJson(jsonDecode(json));
  Serializer<ListarRankingBasicoVariables> varsSerializer = (ListarRankingBasicoVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListarRankingBasicoData, ListarRankingBasicoVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListarRankingBasicoData, ListarRankingBasicoVariables> ref() {
    ListarRankingBasicoVariables vars= ListarRankingBasicoVariables(grupoId: grupoId,limite: _limite,);
    return _dataConnect.query("ListarRankingBasico", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListarRankingBasicoGrupo {
  final String id;
  final String nome;
  ListarRankingBasicoGrupo.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarRankingBasicoGrupo otherTyped = other as ListarRankingBasicoGrupo;
    return id == otherTyped.id && 
    nome == otherTyped.nome;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    return json;
  }

  ListarRankingBasicoGrupo({
    required this.id,
    required this.nome,
  });
}

@immutable
class ListarRankingBasicoRanking {
  final String id;
  final String nome;
  final String apelido;
  final String? fotoUrl;
  final String posicaoPrincipal;
  final int overall;
  final String nivelCarta;
  ListarRankingBasicoRanking.fromJson(dynamic json):
  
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

    final ListarRankingBasicoRanking otherTyped = other as ListarRankingBasicoRanking;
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

  ListarRankingBasicoRanking({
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
class ListarRankingBasicoData {
  final ListarRankingBasicoGrupo? grupo;
  final List<ListarRankingBasicoRanking> ranking;
  ListarRankingBasicoData.fromJson(dynamic json):
  
  grupo = json['grupo'] == null ? null : ListarRankingBasicoGrupo.fromJson(json['grupo']),
  ranking = (json['ranking'] as List<dynamic>)
        .map((e) => ListarRankingBasicoRanking.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarRankingBasicoData otherTyped = other as ListarRankingBasicoData;
    return grupo == otherTyped.grupo && 
    ranking == otherTyped.ranking;
    
  }
  @override
  int get hashCode => Object.hashAll([grupo.hashCode, ranking.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (grupo != null) {
      json['grupo'] = grupo!.toJson();
    }
    json['ranking'] = ranking.map((e) => e.toJson()).toList();
    return json;
  }

  ListarRankingBasicoData({
    this.grupo,
    required this.ranking,
  });
}

@immutable
class ListarRankingBasicoVariables {
  final String grupoId;
  late final Optional<int>limite;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListarRankingBasicoVariables.fromJson(Map<String, dynamic> json):
  
  grupoId = nativeFromJson<String>(json['grupoId']) {
  
  
  
    limite = Optional.optional(nativeFromJson, nativeToJson);
    limite.value = json['limite'] == null ? null : nativeFromJson<int>(json['limite']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarRankingBasicoVariables otherTyped = other as ListarRankingBasicoVariables;
    return grupoId == otherTyped.grupoId && 
    limite == otherTyped.limite;
    
  }
  @override
  int get hashCode => Object.hashAll([grupoId.hashCode, limite.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['grupoId'] = nativeToJson<String>(grupoId);
    if(limite.state == OptionalState.set) {
      json['limite'] = limite.toJson();
    }
    return json;
  }

  ListarRankingBasicoVariables({
    required this.grupoId,
    required this.limite,
  });
}

