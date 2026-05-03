part of 'bora.dart';

class SalvarPerfilUsuarioBasicoVariablesBuilder {
  String nome;
  String apelido;
  String email;
  Optional<String> _telefone = Optional.optional(nativeFromJson, nativeToJson);
  String cidade;
  String posicaoPrincipal;
  String peDominante;
  int nivelTecnicoInicial;
  int overall;
  String nivelCarta;

  final FirebaseDataConnect _dataConnect;  SalvarPerfilUsuarioBasicoVariablesBuilder telefone(String? t) {
   _telefone.value = t;
   return this;
  }

  SalvarPerfilUsuarioBasicoVariablesBuilder(this._dataConnect, {required  this.nome,required  this.apelido,required  this.email,required  this.cidade,required  this.posicaoPrincipal,required  this.peDominante,required  this.nivelTecnicoInicial,required  this.overall,required  this.nivelCarta,});
  Deserializer<SalvarPerfilUsuarioBasicoData> dataDeserializer = (dynamic json)  => SalvarPerfilUsuarioBasicoData.fromJson(jsonDecode(json));
  Serializer<SalvarPerfilUsuarioBasicoVariables> varsSerializer = (SalvarPerfilUsuarioBasicoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarPerfilUsuarioBasicoData, SalvarPerfilUsuarioBasicoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarPerfilUsuarioBasicoData, SalvarPerfilUsuarioBasicoVariables> ref() {
    SalvarPerfilUsuarioBasicoVariables vars= SalvarPerfilUsuarioBasicoVariables(nome: nome,apelido: apelido,email: email,telefone: _telefone,cidade: cidade,posicaoPrincipal: posicaoPrincipal,peDominante: peDominante,nivelTecnicoInicial: nivelTecnicoInicial,overall: overall,nivelCarta: nivelCarta,);
    return _dataConnect.mutation("SalvarPerfilUsuarioBasico", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarPerfilUsuarioBasicoUsuarioUpsert {
  final String id;
  SalvarPerfilUsuarioBasicoUsuarioUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilUsuarioBasicoUsuarioUpsert otherTyped = other as SalvarPerfilUsuarioBasicoUsuarioUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarPerfilUsuarioBasicoUsuarioUpsert({
    required this.id,
  });
}

@immutable
class SalvarPerfilUsuarioBasicoData {
  final SalvarPerfilUsuarioBasicoUsuarioUpsert usuario_upsert;
  SalvarPerfilUsuarioBasicoData.fromJson(dynamic json):
  
  usuario_upsert = SalvarPerfilUsuarioBasicoUsuarioUpsert.fromJson(json['usuario_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilUsuarioBasicoData otherTyped = other as SalvarPerfilUsuarioBasicoData;
    return usuario_upsert == otherTyped.usuario_upsert;
    
  }
  @override
  int get hashCode => usuario_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['usuario_upsert'] = usuario_upsert.toJson();
    return json;
  }

  SalvarPerfilUsuarioBasicoData({
    required this.usuario_upsert,
  });
}

@immutable
class SalvarPerfilUsuarioBasicoVariables {
  final String nome;
  final String apelido;
  final String email;
  late final Optional<String>telefone;
  final String cidade;
  final String posicaoPrincipal;
  final String peDominante;
  final int nivelTecnicoInicial;
  final int overall;
  final String nivelCarta;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarPerfilUsuarioBasicoVariables.fromJson(Map<String, dynamic> json):
  
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']),
  email = nativeFromJson<String>(json['email']),
  cidade = nativeFromJson<String>(json['cidade']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  peDominante = nativeFromJson<String>(json['peDominante']),
  nivelTecnicoInicial = nativeFromJson<int>(json['nivelTecnicoInicial']),
  overall = nativeFromJson<int>(json['overall']),
  nivelCarta = nativeFromJson<String>(json['nivelCarta']) {
  
  
  
  
  
    telefone = Optional.optional(nativeFromJson, nativeToJson);
    telefone.value = json['telefone'] == null ? null : nativeFromJson<String>(json['telefone']);
  
  
  
  
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilUsuarioBasicoVariables otherTyped = other as SalvarPerfilUsuarioBasicoVariables;
    return nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    email == otherTyped.email && 
    telefone == otherTyped.telefone && 
    cidade == otherTyped.cidade && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    peDominante == otherTyped.peDominante && 
    nivelTecnicoInicial == otherTyped.nivelTecnicoInicial && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([nome.hashCode, apelido.hashCode, email.hashCode, telefone.hashCode, cidade.hashCode, posicaoPrincipal.hashCode, peDominante.hashCode, nivelTecnicoInicial.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    json['email'] = nativeToJson<String>(email);
    if(telefone.state == OptionalState.set) {
      json['telefone'] = telefone.toJson();
    }
    json['cidade'] = nativeToJson<String>(cidade);
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    json['peDominante'] = nativeToJson<String>(peDominante);
    json['nivelTecnicoInicial'] = nativeToJson<int>(nivelTecnicoInicial);
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  SalvarPerfilUsuarioBasicoVariables({
    required this.nome,
    required this.apelido,
    required this.email,
    required this.telefone,
    required this.cidade,
    required this.posicaoPrincipal,
    required this.peDominante,
    required this.nivelTecnicoInicial,
    required this.overall,
    required this.nivelCarta,
  });
}

