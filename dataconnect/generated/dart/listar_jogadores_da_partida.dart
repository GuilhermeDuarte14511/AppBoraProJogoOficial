part of 'bora.dart';

class ListarJogadoresDaPartidaVariablesBuilder {
  String partidaId;

  final FirebaseDataConnect _dataConnect;
  ListarJogadoresDaPartidaVariablesBuilder(this._dataConnect, {required  this.partidaId,});
  Deserializer<ListarJogadoresDaPartidaData> dataDeserializer = (dynamic json)  => ListarJogadoresDaPartidaData.fromJson(jsonDecode(json));
  Serializer<ListarJogadoresDaPartidaVariables> varsSerializer = (ListarJogadoresDaPartidaVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListarJogadoresDaPartidaData, ListarJogadoresDaPartidaVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListarJogadoresDaPartidaData, ListarJogadoresDaPartidaVariables> ref() {
    ListarJogadoresDaPartidaVariables vars= ListarJogadoresDaPartidaVariables(partidaId: partidaId,);
    return _dataConnect.query("ListarJogadoresDaPartida", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListarJogadoresDaPartidaPartida {
  final String id;
  final String titulo;
  final String status;
  ListarJogadoresDaPartidaPartida.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  titulo = nativeFromJson<String>(json['titulo']),
  status = nativeFromJson<String>(json['status']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarJogadoresDaPartidaPartida otherTyped = other as ListarJogadoresDaPartidaPartida;
    return id == otherTyped.id && 
    titulo == otherTyped.titulo && 
    status == otherTyped.status;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, titulo.hashCode, status.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['titulo'] = nativeToJson<String>(titulo);
    json['status'] = nativeToJson<String>(status);
    return json;
  }

  ListarJogadoresDaPartidaPartida({
    required this.id,
    required this.titulo,
    required this.status,
  });
}

@immutable
class ListarJogadoresDaPartidaJogadores {
  final String id;
  final String usuarioId;
  final String statusPresenca;
  final String origem;
  final int? ordemListaEspera;
  final Timestamp? confirmadoEm;
  final ListarJogadoresDaPartidaJogadoresUsuario usuario;
  ListarJogadoresDaPartidaJogadores.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  usuarioId = nativeFromJson<String>(json['usuarioId']),
  statusPresenca = nativeFromJson<String>(json['statusPresenca']),
  origem = nativeFromJson<String>(json['origem']),
  ordemListaEspera = json['ordemListaEspera'] == null ? null : nativeFromJson<int>(json['ordemListaEspera']),
  confirmadoEm = json['confirmadoEm'] == null ? null : Timestamp.fromJson(json['confirmadoEm']),
  usuario = ListarJogadoresDaPartidaJogadoresUsuario.fromJson(json['usuario']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarJogadoresDaPartidaJogadores otherTyped = other as ListarJogadoresDaPartidaJogadores;
    return id == otherTyped.id && 
    usuarioId == otherTyped.usuarioId && 
    statusPresenca == otherTyped.statusPresenca && 
    origem == otherTyped.origem && 
    ordemListaEspera == otherTyped.ordemListaEspera && 
    confirmadoEm == otherTyped.confirmadoEm && 
    usuario == otherTyped.usuario;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, usuarioId.hashCode, statusPresenca.hashCode, origem.hashCode, ordemListaEspera.hashCode, confirmadoEm.hashCode, usuario.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
    json['statusPresenca'] = nativeToJson<String>(statusPresenca);
    json['origem'] = nativeToJson<String>(origem);
    if (ordemListaEspera != null) {
      json['ordemListaEspera'] = nativeToJson<int?>(ordemListaEspera);
    }
    if (confirmadoEm != null) {
      json['confirmadoEm'] = confirmadoEm!.toJson();
    }
    json['usuario'] = usuario.toJson();
    return json;
  }

  ListarJogadoresDaPartidaJogadores({
    required this.id,
    required this.usuarioId,
    required this.statusPresenca,
    required this.origem,
    this.ordemListaEspera,
    this.confirmadoEm,
    required this.usuario,
  });
}

@immutable
class ListarJogadoresDaPartidaJogadoresUsuario {
  final String id;
  final String nome;
  final String apelido;
  final String? fotoUrl;
  final String posicaoPrincipal;
  final int? numeroCamisa;
  final int overall;
  final String nivelCarta;
  ListarJogadoresDaPartidaJogadoresUsuario.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  numeroCamisa = json['numeroCamisa'] == null ? null : nativeFromJson<int>(json['numeroCamisa']),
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

    final ListarJogadoresDaPartidaJogadoresUsuario otherTyped = other as ListarJogadoresDaPartidaJogadoresUsuario;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    fotoUrl == otherTyped.fotoUrl && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    numeroCamisa == otherTyped.numeroCamisa && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, apelido.hashCode, fotoUrl.hashCode, posicaoPrincipal.hashCode, numeroCamisa.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    if (numeroCamisa != null) {
      json['numeroCamisa'] = nativeToJson<int?>(numeroCamisa);
    }
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  ListarJogadoresDaPartidaJogadoresUsuario({
    required this.id,
    required this.nome,
    required this.apelido,
    this.fotoUrl,
    required this.posicaoPrincipal,
    this.numeroCamisa,
    required this.overall,
    required this.nivelCarta,
  });
}

@immutable
class ListarJogadoresDaPartidaData {
  final ListarJogadoresDaPartidaPartida? partida;
  final List<ListarJogadoresDaPartidaJogadores> jogadores;
  ListarJogadoresDaPartidaData.fromJson(dynamic json):
  
  partida = json['partida'] == null ? null : ListarJogadoresDaPartidaPartida.fromJson(json['partida']),
  jogadores = (json['jogadores'] as List<dynamic>)
        .map((e) => ListarJogadoresDaPartidaJogadores.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarJogadoresDaPartidaData otherTyped = other as ListarJogadoresDaPartidaData;
    return partida == otherTyped.partida && 
    jogadores == otherTyped.jogadores;
    
  }
  @override
  int get hashCode => Object.hashAll([partida.hashCode, jogadores.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (partida != null) {
      json['partida'] = partida!.toJson();
    }
    json['jogadores'] = jogadores.map((e) => e.toJson()).toList();
    return json;
  }

  ListarJogadoresDaPartidaData({
    this.partida,
    required this.jogadores,
  });
}

@immutable
class ListarJogadoresDaPartidaVariables {
  final String partidaId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListarJogadoresDaPartidaVariables.fromJson(Map<String, dynamic> json):
  
  partidaId = nativeFromJson<String>(json['partidaId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarJogadoresDaPartidaVariables otherTyped = other as ListarJogadoresDaPartidaVariables;
    return partidaId == otherTyped.partidaId;
    
  }
  @override
  int get hashCode => partidaId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidaId'] = nativeToJson<String>(partidaId);
    return json;
  }

  ListarJogadoresDaPartidaVariables({
    required this.partidaId,
  });
}

