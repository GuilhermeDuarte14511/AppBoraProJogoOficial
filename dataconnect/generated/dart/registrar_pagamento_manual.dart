part of 'bora.dart';

class RegistrarPagamentoManualVariablesBuilder {
  String id;
  String grupoId;
  String usuarioId;
  Optional<String> _partidaId = Optional.optional(nativeFromJson, nativeToJson);
  String competencia;
  int valorCentavos;
  String metodoPagamento;
  String caixaMovimentacaoId;
  Optional<Timestamp> _pagoEm = Optional.optional((json) => json['pagoEm'] = Timestamp.fromJson(json['pagoEm']), defaultSerializer);
  Optional<String> _observacao = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  RegistrarPagamentoManualVariablesBuilder partidaId(String? t) {
   _partidaId.value = t;
   return this;
  }
  RegistrarPagamentoManualVariablesBuilder pagoEm(Timestamp? t) {
   _pagoEm.value = t;
   return this;
  }
  RegistrarPagamentoManualVariablesBuilder observacao(String? t) {
   _observacao.value = t;
   return this;
  }

  RegistrarPagamentoManualVariablesBuilder(this._dataConnect, {required  this.id,required  this.grupoId,required  this.usuarioId,required  this.competencia,required  this.valorCentavos,required  this.metodoPagamento,required  this.caixaMovimentacaoId,});
  Deserializer<RegistrarPagamentoManualData> dataDeserializer = (dynamic json)  => RegistrarPagamentoManualData.fromJson(jsonDecode(json));
  Serializer<RegistrarPagamentoManualVariables> varsSerializer = (RegistrarPagamentoManualVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<RegistrarPagamentoManualData, RegistrarPagamentoManualVariables>> execute() {
    return ref().execute();
  }

  MutationRef<RegistrarPagamentoManualData, RegistrarPagamentoManualVariables> ref() {
    RegistrarPagamentoManualVariables vars= RegistrarPagamentoManualVariables(id: id,grupoId: grupoId,usuarioId: usuarioId,partidaId: _partidaId,competencia: competencia,valorCentavos: valorCentavos,metodoPagamento: metodoPagamento,caixaMovimentacaoId: caixaMovimentacaoId,pagoEm: _pagoEm,observacao: _observacao,);
    return _dataConnect.mutation("RegistrarPagamentoManual", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class RegistrarPagamentoManualPagamentoInsert {
  final String id;
  RegistrarPagamentoManualPagamentoInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RegistrarPagamentoManualPagamentoInsert otherTyped = other as RegistrarPagamentoManualPagamentoInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RegistrarPagamentoManualPagamentoInsert({
    required this.id,
  });
}

@immutable
class RegistrarPagamentoManualCaixaMovimentacaoInsert {
  final String id;
  RegistrarPagamentoManualCaixaMovimentacaoInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RegistrarPagamentoManualCaixaMovimentacaoInsert otherTyped = other as RegistrarPagamentoManualCaixaMovimentacaoInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RegistrarPagamentoManualCaixaMovimentacaoInsert({
    required this.id,
  });
}

@immutable
class RegistrarPagamentoManualData {
  final RegistrarPagamentoManualPagamentoInsert pagamento_insert;
  final RegistrarPagamentoManualCaixaMovimentacaoInsert caixaMovimentacao_insert;
  RegistrarPagamentoManualData.fromJson(dynamic json):
  
  pagamento_insert = RegistrarPagamentoManualPagamentoInsert.fromJson(json['pagamento_insert']),
  caixaMovimentacao_insert = RegistrarPagamentoManualCaixaMovimentacaoInsert.fromJson(json['caixaMovimentacao_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RegistrarPagamentoManualData otherTyped = other as RegistrarPagamentoManualData;
    return pagamento_insert == otherTyped.pagamento_insert && 
    caixaMovimentacao_insert == otherTyped.caixaMovimentacao_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([pagamento_insert.hashCode, caixaMovimentacao_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['pagamento_insert'] = pagamento_insert.toJson();
    json['caixaMovimentacao_insert'] = caixaMovimentacao_insert.toJson();
    return json;
  }

  RegistrarPagamentoManualData({
    required this.pagamento_insert,
    required this.caixaMovimentacao_insert,
  });
}

@immutable
class RegistrarPagamentoManualVariables {
  final String id;
  final String grupoId;
  final String usuarioId;
  late final Optional<String>partidaId;
  final String competencia;
  final int valorCentavos;
  final String metodoPagamento;
  final String caixaMovimentacaoId;
  late final Optional<Timestamp>pagoEm;
  late final Optional<String>observacao;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  RegistrarPagamentoManualVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  grupoId = nativeFromJson<String>(json['grupoId']),
  usuarioId = nativeFromJson<String>(json['usuarioId']),
  competencia = nativeFromJson<String>(json['competencia']),
  valorCentavos = nativeFromJson<int>(json['valorCentavos']),
  metodoPagamento = nativeFromJson<String>(json['metodoPagamento']),
  caixaMovimentacaoId = nativeFromJson<String>(json['caixaMovimentacaoId']) {
  
  
  
  
  
    partidaId = Optional.optional(nativeFromJson, nativeToJson);
    partidaId.value = json['partidaId'] == null ? null : nativeFromJson<String>(json['partidaId']);
  
  
  
  
  
  
    pagoEm = Optional.optional((json) => json['pagoEm'] = Timestamp.fromJson(json['pagoEm']), defaultSerializer);
    pagoEm.value = json['pagoEm'] == null ? null : Timestamp.fromJson(json['pagoEm']);
  
  
    observacao = Optional.optional(nativeFromJson, nativeToJson);
    observacao.value = json['observacao'] == null ? null : nativeFromJson<String>(json['observacao']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RegistrarPagamentoManualVariables otherTyped = other as RegistrarPagamentoManualVariables;
    return id == otherTyped.id && 
    grupoId == otherTyped.grupoId && 
    usuarioId == otherTyped.usuarioId && 
    partidaId == otherTyped.partidaId && 
    competencia == otherTyped.competencia && 
    valorCentavos == otherTyped.valorCentavos && 
    metodoPagamento == otherTyped.metodoPagamento && 
    caixaMovimentacaoId == otherTyped.caixaMovimentacaoId && 
    pagoEm == otherTyped.pagoEm && 
    observacao == otherTyped.observacao;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, grupoId.hashCode, usuarioId.hashCode, partidaId.hashCode, competencia.hashCode, valorCentavos.hashCode, metodoPagamento.hashCode, caixaMovimentacaoId.hashCode, pagoEm.hashCode, observacao.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['grupoId'] = nativeToJson<String>(grupoId);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
    if(partidaId.state == OptionalState.set) {
      json['partidaId'] = partidaId.toJson();
    }
    json['competencia'] = nativeToJson<String>(competencia);
    json['valorCentavos'] = nativeToJson<int>(valorCentavos);
    json['metodoPagamento'] = nativeToJson<String>(metodoPagamento);
    json['caixaMovimentacaoId'] = nativeToJson<String>(caixaMovimentacaoId);
    if(pagoEm.state == OptionalState.set) {
      json['pagoEm'] = pagoEm.toJson();
    }
    if(observacao.state == OptionalState.set) {
      json['observacao'] = observacao.toJson();
    }
    return json;
  }

  RegistrarPagamentoManualVariables({
    required this.id,
    required this.grupoId,
    required this.usuarioId,
    required this.partidaId,
    required this.competencia,
    required this.valorCentavos,
    required this.metodoPagamento,
    required this.caixaMovimentacaoId,
    required this.pagoEm,
    required this.observacao,
  });
}

