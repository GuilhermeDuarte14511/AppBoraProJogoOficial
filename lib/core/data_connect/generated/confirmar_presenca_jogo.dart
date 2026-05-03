part of 'bora.dart';

class ConfirmarPresencaJogoVariablesBuilder {
  String id;
  String partidaId;

  final FirebaseDataConnect _dataConnect;
  ConfirmarPresencaJogoVariablesBuilder(this._dataConnect, {required  this.id,required  this.partidaId,});
  Deserializer<ConfirmarPresencaJogoData> dataDeserializer = (dynamic json)  => ConfirmarPresencaJogoData.fromJson(jsonDecode(json));
  Serializer<ConfirmarPresencaJogoVariables> varsSerializer = (ConfirmarPresencaJogoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<ConfirmarPresencaJogoData, ConfirmarPresencaJogoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<ConfirmarPresencaJogoData, ConfirmarPresencaJogoVariables> ref() {
    ConfirmarPresencaJogoVariables vars= ConfirmarPresencaJogoVariables(id: id,partidaId: partidaId,);
    return _dataConnect.mutation("ConfirmarPresencaJogo", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ConfirmarPresencaJogoPartidaJogadorUpsert {
  final String partidaId;
  final String usuarioId;
  ConfirmarPresencaJogoPartidaJogadorUpsert.fromJson(dynamic json):
  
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

    final ConfirmarPresencaJogoPartidaJogadorUpsert otherTyped = other as ConfirmarPresencaJogoPartidaJogadorUpsert;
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

  ConfirmarPresencaJogoPartidaJogadorUpsert({
    required this.partidaId,
    required this.usuarioId,
  });
}

@immutable
class ConfirmarPresencaJogoData {
  final ConfirmarPresencaJogoPartidaJogadorUpsert partidaJogador_upsert;
  ConfirmarPresencaJogoData.fromJson(dynamic json):
  
  partidaJogador_upsert = ConfirmarPresencaJogoPartidaJogadorUpsert.fromJson(json['partidaJogador_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ConfirmarPresencaJogoData otherTyped = other as ConfirmarPresencaJogoData;
    return partidaJogador_upsert == otherTyped.partidaJogador_upsert;
    
  }
  @override
  int get hashCode => partidaJogador_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['partidaJogador_upsert'] = partidaJogador_upsert.toJson();
    return json;
  }

  ConfirmarPresencaJogoData({
    required this.partidaJogador_upsert,
  });
}

@immutable
class ConfirmarPresencaJogoVariables {
  final String id;
  final String partidaId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ConfirmarPresencaJogoVariables.fromJson(Map<String, dynamic> json):
  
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

    final ConfirmarPresencaJogoVariables otherTyped = other as ConfirmarPresencaJogoVariables;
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

  ConfirmarPresencaJogoVariables({
    required this.id,
    required this.partidaId,
  });
}

