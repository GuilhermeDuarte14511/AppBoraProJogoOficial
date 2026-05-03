part of 'bora.dart';

class ListarMeusGruposVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListarMeusGruposVariablesBuilder(this._dataConnect, );
  Deserializer<ListarMeusGruposData> dataDeserializer = (dynamic json)  => ListarMeusGruposData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListarMeusGruposData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListarMeusGruposData, void> ref() {
    
    return _dataConnect.query("ListarMeusGrupos", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListarMeusGruposUsuario {
  final String id;
  final String nome;
  final String? fotoUrl;
  final String posicaoPrincipal;
  final int overall;
  final List<ListarMeusGruposUsuarioGrupos> grupos;
  ListarMeusGruposUsuario.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  overall = nativeFromJson<int>(json['overall']),
  grupos = (json['grupos'] as List<dynamic>)
        .map((e) => ListarMeusGruposUsuarioGrupos.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMeusGruposUsuario otherTyped = other as ListarMeusGruposUsuario;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    fotoUrl == otherTyped.fotoUrl && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    overall == otherTyped.overall && 
    grupos == otherTyped.grupos;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, fotoUrl.hashCode, posicaoPrincipal.hashCode, overall.hashCode, grupos.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    json['overall'] = nativeToJson<int>(overall);
    json['grupos'] = grupos.map((e) => e.toJson()).toList();
    return json;
  }

  ListarMeusGruposUsuario({
    required this.id,
    required this.nome,
    this.fotoUrl,
    required this.posicaoPrincipal,
    required this.overall,
    required this.grupos,
  });
}

@immutable
class ListarMeusGruposUsuarioGrupos {
  final String id;
  final String nome;
  final String descricao;
  final String cidade;
  final String localPadrao;
  final String diaSemana;
  final String horarioPadrao;
  final int valorMensalCentavos;
  final int valorAvulsoCentavos;
  final int limiteJogadores;
  final bool permiteConvidados;
  final bool permiteRanking;
  final bool ativo;
  ListarMeusGruposUsuarioGrupos.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  descricao = nativeFromJson<String>(json['descricao']),
  cidade = nativeFromJson<String>(json['cidade']),
  localPadrao = nativeFromJson<String>(json['localPadrao']),
  diaSemana = nativeFromJson<String>(json['diaSemana']),
  horarioPadrao = nativeFromJson<String>(json['horarioPadrao']),
  valorMensalCentavos = nativeFromJson<int>(json['valorMensalCentavos']),
  valorAvulsoCentavos = nativeFromJson<int>(json['valorAvulsoCentavos']),
  limiteJogadores = nativeFromJson<int>(json['limiteJogadores']),
  permiteConvidados = nativeFromJson<bool>(json['permiteConvidados']),
  permiteRanking = nativeFromJson<bool>(json['permiteRanking']),
  ativo = nativeFromJson<bool>(json['ativo']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMeusGruposUsuarioGrupos otherTyped = other as ListarMeusGruposUsuarioGrupos;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    descricao == otherTyped.descricao && 
    cidade == otherTyped.cidade && 
    localPadrao == otherTyped.localPadrao && 
    diaSemana == otherTyped.diaSemana && 
    horarioPadrao == otherTyped.horarioPadrao && 
    valorMensalCentavos == otherTyped.valorMensalCentavos && 
    valorAvulsoCentavos == otherTyped.valorAvulsoCentavos && 
    limiteJogadores == otherTyped.limiteJogadores && 
    permiteConvidados == otherTyped.permiteConvidados && 
    permiteRanking == otherTyped.permiteRanking && 
    ativo == otherTyped.ativo;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, descricao.hashCode, cidade.hashCode, localPadrao.hashCode, diaSemana.hashCode, horarioPadrao.hashCode, valorMensalCentavos.hashCode, valorAvulsoCentavos.hashCode, limiteJogadores.hashCode, permiteConvidados.hashCode, permiteRanking.hashCode, ativo.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['descricao'] = nativeToJson<String>(descricao);
    json['cidade'] = nativeToJson<String>(cidade);
    json['localPadrao'] = nativeToJson<String>(localPadrao);
    json['diaSemana'] = nativeToJson<String>(diaSemana);
    json['horarioPadrao'] = nativeToJson<String>(horarioPadrao);
    json['valorMensalCentavos'] = nativeToJson<int>(valorMensalCentavos);
    json['valorAvulsoCentavos'] = nativeToJson<int>(valorAvulsoCentavos);
    json['limiteJogadores'] = nativeToJson<int>(limiteJogadores);
    json['permiteConvidados'] = nativeToJson<bool>(permiteConvidados);
    json['permiteRanking'] = nativeToJson<bool>(permiteRanking);
    json['ativo'] = nativeToJson<bool>(ativo);
    return json;
  }

  ListarMeusGruposUsuarioGrupos({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.cidade,
    required this.localPadrao,
    required this.diaSemana,
    required this.horarioPadrao,
    required this.valorMensalCentavos,
    required this.valorAvulsoCentavos,
    required this.limiteJogadores,
    required this.permiteConvidados,
    required this.permiteRanking,
    required this.ativo,
  });
}

@immutable
class ListarMeusGruposData {
  final ListarMeusGruposUsuario? usuario;
  ListarMeusGruposData.fromJson(dynamic json):
  
  usuario = json['usuario'] == null ? null : ListarMeusGruposUsuario.fromJson(json['usuario']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMeusGruposData otherTyped = other as ListarMeusGruposData;
    return usuario == otherTyped.usuario;
    
  }
  @override
  int get hashCode => usuario.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (usuario != null) {
      json['usuario'] = usuario!.toJson();
    }
    return json;
  }

  ListarMeusGruposData({
    this.usuario,
  });
}

