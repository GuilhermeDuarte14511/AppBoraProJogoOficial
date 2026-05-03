part of 'bora.dart';

class SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder {
  String nome;
  String apelido;
  String email;
  Optional<String> _telefone = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _fotoUrl = Optional.optional(nativeFromJson, nativeToJson);
  String cidade;
  String posicaoPrincipal;
  String peDominante;
  Optional<int> _numeroCamisa = Optional.optional(nativeFromJson, nativeToJson);
  int nivelTecnicoInicial;
  String tipoJogador;
  Optional<List<String>> _estilosDeJogo = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));
  int overall;
  String nivelCarta;

  final FirebaseDataConnect _dataConnect;  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder telefone(String? t) {
   _telefone.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder fotoUrl(String? t) {
   _fotoUrl.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder numeroCamisa(int? t) {
   _numeroCamisa.value = t;
   return this;
  }
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder estilosDeJogo(List<String>? t) {
   _estilosDeJogo.value = t;
   return this;
  }

  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder(this._dataConnect, {required  this.nome,required  this.apelido,required  this.email,required  this.cidade,required  this.posicaoPrincipal,required  this.peDominante,required  this.nivelTecnicoInicial,required  this.tipoJogador,required  this.overall,required  this.nivelCarta,});
  Deserializer<SalvarPerfilEsportivoPrimeiroAcessoData> dataDeserializer = (dynamic json)  => SalvarPerfilEsportivoPrimeiroAcessoData.fromJson(jsonDecode(json));
  Serializer<SalvarPerfilEsportivoPrimeiroAcessoVariables> varsSerializer = (SalvarPerfilEsportivoPrimeiroAcessoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarPerfilEsportivoPrimeiroAcessoData, SalvarPerfilEsportivoPrimeiroAcessoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarPerfilEsportivoPrimeiroAcessoData, SalvarPerfilEsportivoPrimeiroAcessoVariables> ref() {
    SalvarPerfilEsportivoPrimeiroAcessoVariables vars= SalvarPerfilEsportivoPrimeiroAcessoVariables(nome: nome,apelido: apelido,email: email,telefone: _telefone,fotoUrl: _fotoUrl,cidade: cidade,posicaoPrincipal: posicaoPrincipal,peDominante: peDominante,numeroCamisa: _numeroCamisa,nivelTecnicoInicial: nivelTecnicoInicial,tipoJogador: tipoJogador,estilosDeJogo: _estilosDeJogo,overall: overall,nivelCarta: nivelCarta,);
    return _dataConnect.mutation("SalvarPerfilEsportivoPrimeiroAcesso", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert {
  final String id;
  SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert otherTyped = other as SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert({
    required this.id,
  });
}

@immutable
class SalvarPerfilEsportivoPrimeiroAcessoData {
  final SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert usuario_upsert;
  SalvarPerfilEsportivoPrimeiroAcessoData.fromJson(dynamic json):
  
  usuario_upsert = SalvarPerfilEsportivoPrimeiroAcessoUsuarioUpsert.fromJson(json['usuario_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilEsportivoPrimeiroAcessoData otherTyped = other as SalvarPerfilEsportivoPrimeiroAcessoData;
    return usuario_upsert == otherTyped.usuario_upsert;
    
  }
  @override
  int get hashCode => usuario_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['usuario_upsert'] = usuario_upsert.toJson();
    return json;
  }

  SalvarPerfilEsportivoPrimeiroAcessoData({
    required this.usuario_upsert,
  });
}

@immutable
class SalvarPerfilEsportivoPrimeiroAcessoVariables {
  final String nome;
  final String apelido;
  final String email;
  late final Optional<String>telefone;
  late final Optional<String>fotoUrl;
  final String cidade;
  final String posicaoPrincipal;
  final String peDominante;
  late final Optional<int>numeroCamisa;
  final int nivelTecnicoInicial;
  final String tipoJogador;
  late final Optional<List<String>>estilosDeJogo;
  final int overall;
  final String nivelCarta;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarPerfilEsportivoPrimeiroAcessoVariables.fromJson(Map<String, dynamic> json):
  
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']),
  email = nativeFromJson<String>(json['email']),
  cidade = nativeFromJson<String>(json['cidade']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  peDominante = nativeFromJson<String>(json['peDominante']),
  nivelTecnicoInicial = nativeFromJson<int>(json['nivelTecnicoInicial']),
  tipoJogador = nativeFromJson<String>(json['tipoJogador']),
  overall = nativeFromJson<int>(json['overall']),
  nivelCarta = nativeFromJson<String>(json['nivelCarta']) {
  
  
  
  
  
    telefone = Optional.optional(nativeFromJson, nativeToJson);
    telefone.value = json['telefone'] == null ? null : nativeFromJson<String>(json['telefone']);
  
  
    fotoUrl = Optional.optional(nativeFromJson, nativeToJson);
    fotoUrl.value = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']);
  
  
  
  
  
    numeroCamisa = Optional.optional(nativeFromJson, nativeToJson);
    numeroCamisa.value = json['numeroCamisa'] == null ? null : nativeFromJson<int>(json['numeroCamisa']);
  
  
  
  
    estilosDeJogo = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));
    estilosDeJogo.value = json['estilosDeJogo'] == null ? null : (json['estilosDeJogo'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilEsportivoPrimeiroAcessoVariables otherTyped = other as SalvarPerfilEsportivoPrimeiroAcessoVariables;
    return nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    email == otherTyped.email && 
    telefone == otherTyped.telefone && 
    fotoUrl == otherTyped.fotoUrl && 
    cidade == otherTyped.cidade && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    peDominante == otherTyped.peDominante && 
    numeroCamisa == otherTyped.numeroCamisa && 
    nivelTecnicoInicial == otherTyped.nivelTecnicoInicial && 
    tipoJogador == otherTyped.tipoJogador && 
    estilosDeJogo == otherTyped.estilosDeJogo && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([nome.hashCode, apelido.hashCode, email.hashCode, telefone.hashCode, fotoUrl.hashCode, cidade.hashCode, posicaoPrincipal.hashCode, peDominante.hashCode, numeroCamisa.hashCode, nivelTecnicoInicial.hashCode, tipoJogador.hashCode, estilosDeJogo.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    json['email'] = nativeToJson<String>(email);
    if(telefone.state == OptionalState.set) {
      json['telefone'] = telefone.toJson();
    }
    if(fotoUrl.state == OptionalState.set) {
      json['fotoUrl'] = fotoUrl.toJson();
    }
    json['cidade'] = nativeToJson<String>(cidade);
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    json['peDominante'] = nativeToJson<String>(peDominante);
    if(numeroCamisa.state == OptionalState.set) {
      json['numeroCamisa'] = numeroCamisa.toJson();
    }
    json['nivelTecnicoInicial'] = nativeToJson<int>(nivelTecnicoInicial);
    json['tipoJogador'] = nativeToJson<String>(tipoJogador);
    if(estilosDeJogo.state == OptionalState.set) {
      json['estilosDeJogo'] = estilosDeJogo.toJson();
    }
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  SalvarPerfilEsportivoPrimeiroAcessoVariables({
    required this.nome,
    required this.apelido,
    required this.email,
    required this.telefone,
    required this.fotoUrl,
    required this.cidade,
    required this.posicaoPrincipal,
    required this.peDominante,
    required this.numeroCamisa,
    required this.nivelTecnicoInicial,
    required this.tipoJogador,
    required this.estilosDeJogo,
    required this.overall,
    required this.nivelCarta,
  });
}

