part of 'bora.dart';

class SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder {
  int nivelTecnicoInicial;
  String tipoJogador;
  Optional<List<String>> _estilosDeJogo = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));

  final FirebaseDataConnect _dataConnect;  SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder estilosDeJogo(List<String>? t) {
   _estilosDeJogo.value = t;
   return this;
  }

  SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder(this._dataConnect, {required  this.nivelTecnicoInicial,required  this.tipoJogador,});
  Deserializer<SalvarPerfilTecnicoPrimeiroAcessoData> dataDeserializer = (dynamic json)  => SalvarPerfilTecnicoPrimeiroAcessoData.fromJson(jsonDecode(json));
  Serializer<SalvarPerfilTecnicoPrimeiroAcessoVariables> varsSerializer = (SalvarPerfilTecnicoPrimeiroAcessoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarPerfilTecnicoPrimeiroAcessoData, SalvarPerfilTecnicoPrimeiroAcessoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarPerfilTecnicoPrimeiroAcessoData, SalvarPerfilTecnicoPrimeiroAcessoVariables> ref() {
    SalvarPerfilTecnicoPrimeiroAcessoVariables vars= SalvarPerfilTecnicoPrimeiroAcessoVariables(nivelTecnicoInicial: nivelTecnicoInicial,tipoJogador: tipoJogador,estilosDeJogo: _estilosDeJogo,);
    return _dataConnect.mutation("SalvarPerfilTecnicoPrimeiroAcesso", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate {
  final String id;
  SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate otherTyped = other as SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate({
    required this.id,
  });
}

@immutable
class SalvarPerfilTecnicoPrimeiroAcessoData {
  final SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate? usuario_update;
  SalvarPerfilTecnicoPrimeiroAcessoData.fromJson(dynamic json):
  
  usuario_update = json['usuario_update'] == null ? null : SalvarPerfilTecnicoPrimeiroAcessoUsuarioUpdate.fromJson(json['usuario_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarPerfilTecnicoPrimeiroAcessoData otherTyped = other as SalvarPerfilTecnicoPrimeiroAcessoData;
    return usuario_update == otherTyped.usuario_update;
    
  }
  @override
  int get hashCode => usuario_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (usuario_update != null) {
      json['usuario_update'] = usuario_update!.toJson();
    }
    return json;
  }

  SalvarPerfilTecnicoPrimeiroAcessoData({
    this.usuario_update,
  });
}

@immutable
class SalvarPerfilTecnicoPrimeiroAcessoVariables {
  final int nivelTecnicoInicial;
  final String tipoJogador;
  late final Optional<List<String>>estilosDeJogo;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarPerfilTecnicoPrimeiroAcessoVariables.fromJson(Map<String, dynamic> json):
  
  nivelTecnicoInicial = nativeFromJson<int>(json['nivelTecnicoInicial']),
  tipoJogador = nativeFromJson<String>(json['tipoJogador']) {
  
  
  
  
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

    final SalvarPerfilTecnicoPrimeiroAcessoVariables otherTyped = other as SalvarPerfilTecnicoPrimeiroAcessoVariables;
    return nivelTecnicoInicial == otherTyped.nivelTecnicoInicial && 
    tipoJogador == otherTyped.tipoJogador && 
    estilosDeJogo == otherTyped.estilosDeJogo;
    
  }
  @override
  int get hashCode => Object.hashAll([nivelTecnicoInicial.hashCode, tipoJogador.hashCode, estilosDeJogo.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['nivelTecnicoInicial'] = nativeToJson<int>(nivelTecnicoInicial);
    json['tipoJogador'] = nativeToJson<String>(tipoJogador);
    if(estilosDeJogo.state == OptionalState.set) {
      json['estilosDeJogo'] = estilosDeJogo.toJson();
    }
    return json;
  }

  SalvarPerfilTecnicoPrimeiroAcessoVariables({
    required this.nivelTecnicoInicial,
    required this.tipoJogador,
    required this.estilosDeJogo,
  });
}

