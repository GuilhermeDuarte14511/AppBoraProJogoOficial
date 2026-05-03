part of 'bora.dart';

class CancelarPresencaJogoVariablesBuilder {
  String id;
  String partidaId;

  final FirebaseDataConnect _dataConnect;
  CancelarPresencaJogoVariablesBuilder(this._dataConnect, {required  this.id,required  this.partidaId,});
  Deserializer<CancelarPresencaJogoData> dataDeserializer = (dynamic json)  => CancelarPresencaJogoData.fromJson(jsonDecode(json));
  Serializer<CancelarPresencaJogoVariables> varsSerializer = (CancelarPresencaJogoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CancelarPresencaJogoData, CancelarPresencaJogoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CancelarPresencaJogoData, CancelarPresencaJogoVariables> ref() {
    CancelarPresencaJogoVariables vars= CancelarPresencaJogoVariables(id: id,partidaId: partidaId,);
    return _dataConnect.mutation("CancelarPresencaJogo", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CancelarPresencaJogoPartidaJogadorUpsert {
  final String partidaId;
  final String usuarioId;
  CancelarPresencaJogoPartidaJogadorUpsert.fromJson(dynamic json):
  
  partidaId = nativeFromJson<String>(json['partidaId']),
  usuarioId = nativeFromJson<String>(json['usuarioId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelarPresencaJogoPartidaJogadorUpsert otherTyped = other as CancelarPresencaJogoPartidaJogadorUpsert;
    return partidaId == otherTyped.partidaId && 
    usuarioId == otherTyped.usuarioId;
    
  }
  @override
  int get hashCode => Object.hashAll([partidaId.hashCode, usuarioId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidaId'] = nativeToJson<String>(partidaId);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
    return json;
  }

  CancelarPresencaJogoPartidaJogadorUpsert({
    required this.partidaId,
    required this.usuarioId,
  });
}

@immutable
class CancelarPresencaJogoData {
  final CancelarPresencaJogoPartidaJogadorUpsert partidaJogador_upsert;
  CancelarPresencaJogoData.fromJson(dynamic json):
  
  partidaJogador_upsert = CancelarPresencaJogoPartidaJogadorUpsert.fromJson(json['partidaJogador_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelarPresencaJogoData otherTyped = other as CancelarPresencaJogoData;
    return partidaJogador_upsert == otherTyped.partidaJogador_upsert;
    
  }
  @override
  int get hashCode => partidaJogador_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidaJogador_upsert'] = partidaJogador_upsert.toJson();
    return json;
  }

  CancelarPresencaJogoData({
    required this.partidaJogador_upsert,
  });
}

@immutable
class CancelarPresencaJogoVariables {
  final String id;
  final String partidaId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CancelarPresencaJogoVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  partidaId = nativeFromJson<String>(json['partidaId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelarPresencaJogoVariables otherTyped = other as CancelarPresencaJogoVariables;
    return id == otherTyped.id && 
    partidaId == otherTyped.partidaId;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, partidaId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['partidaId'] = nativeToJson<String>(partidaId);
    return json;
  }

  CancelarPresencaJogoVariables({
    required this.id,
    required this.partidaId,
  });
}

