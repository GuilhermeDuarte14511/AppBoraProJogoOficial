part of 'bora.dart';

class ListarMinhasEstatisticasVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListarMinhasEstatisticasVariablesBuilder(this._dataConnect, );
  Deserializer<ListarMinhasEstatisticasData> dataDeserializer = (dynamic json)  => ListarMinhasEstatisticasData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListarMinhasEstatisticasData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListarMinhasEstatisticasData, void> ref() {
    
    return _dataConnect.query("ListarMinhasEstatisticas", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListarMinhasEstatisticasUsuario {
  final String id;
  final List<ListarMinhasEstatisticasUsuarioEstatisticas> estatisticas;
  ListarMinhasEstatisticasUsuario.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  estatisticas = (json['estatisticas'] as List<dynamic>)
        .map((e) => ListarMinhasEstatisticasUsuarioEstatisticas.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMinhasEstatisticasUsuario otherTyped = other as ListarMinhasEstatisticasUsuario;
    return id == otherTyped.id && 
    estatisticas == otherTyped.estatisticas;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, estatisticas.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['estatisticas'] = estatisticas.map((e) => e.toJson()).toList();
    return json;
  }

  ListarMinhasEstatisticasUsuario({
    required this.id,
    required this.estatisticas,
  });
}

@immutable
class ListarMinhasEstatisticasUsuarioEstatisticas {
  final String id;
  final int gols;
  final int assistencias;
  final String partidaId;
  ListarMinhasEstatisticasUsuarioEstatisticas.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  gols = nativeFromJson<int>(json['gols']),
  assistencias = nativeFromJson<int>(json['assistencias']),
  partidaId = nativeFromJson<String>(json['partidaId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMinhasEstatisticasUsuarioEstatisticas otherTyped = other as ListarMinhasEstatisticasUsuarioEstatisticas;
    return id == otherTyped.id && 
    gols == otherTyped.gols && 
    assistencias == otherTyped.assistencias && 
    partidaId == otherTyped.partidaId;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, gols.hashCode, assistencias.hashCode, partidaId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['gols'] = nativeToJson<int>(gols);
    json['assistencias'] = nativeToJson<int>(assistencias);
    json['partidaId'] = nativeToJson<String>(partidaId);
    return json;
  }

  ListarMinhasEstatisticasUsuarioEstatisticas({
    required this.id,
    required this.gols,
    required this.assistencias,
    required this.partidaId,
  });
}

@immutable
class ListarMinhasEstatisticasData {
  final ListarMinhasEstatisticasUsuario? usuario;
  ListarMinhasEstatisticasData.fromJson(dynamic json):
  
  usuario = json['usuario'] == null ? null : ListarMinhasEstatisticasUsuario.fromJson(json['usuario']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListarMinhasEstatisticasData otherTyped = other as ListarMinhasEstatisticasData;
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

  ListarMinhasEstatisticasData({
    this.usuario,
  });
}

