part of 'bora.dart';

class SalvarProgressoPrimeiroAcessoVariablesBuilder {
  String status;
  bool onboardingVisto;
  Optional<Timestamp> _completedAt = Optional.optional((json) => json['completedAt'] = Timestamp.fromJson(json['completedAt']), defaultSerializer);

  final FirebaseDataConnect _dataConnect;  SalvarProgressoPrimeiroAcessoVariablesBuilder completedAt(Timestamp? t) {
   _completedAt.value = t;
   return this;
  }

  SalvarProgressoPrimeiroAcessoVariablesBuilder(this._dataConnect, {required  this.status,required  this.onboardingVisto,});
  Deserializer<SalvarProgressoPrimeiroAcessoData> dataDeserializer = (dynamic json)  => SalvarProgressoPrimeiroAcessoData.fromJson(jsonDecode(json));
  Serializer<SalvarProgressoPrimeiroAcessoVariables> varsSerializer = (SalvarProgressoPrimeiroAcessoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarProgressoPrimeiroAcessoData, SalvarProgressoPrimeiroAcessoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarProgressoPrimeiroAcessoData, SalvarProgressoPrimeiroAcessoVariables> ref() {
    SalvarProgressoPrimeiroAcessoVariables vars= SalvarProgressoPrimeiroAcessoVariables(status: status,onboardingVisto: onboardingVisto,completedAt: _completedAt,);
    return _dataConnect.mutation("SalvarProgressoPrimeiroAcesso", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert {
  final String id;
  SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert otherTyped = other as SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert({
    required this.id,
  });
}

@immutable
class SalvarProgressoPrimeiroAcessoData {
  final SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert firstAccessProgress_upsert;
  SalvarProgressoPrimeiroAcessoData.fromJson(dynamic json):
  
  firstAccessProgress_upsert = SalvarProgressoPrimeiroAcessoFirstAccessProgressUpsert.fromJson(json['firstAccessProgress_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarProgressoPrimeiroAcessoData otherTyped = other as SalvarProgressoPrimeiroAcessoData;
    return firstAccessProgress_upsert == otherTyped.firstAccessProgress_upsert;
    
  }
  @override
  int get hashCode => firstAccessProgress_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['firstAccessProgress_upsert'] = firstAccessProgress_upsert.toJson();
    return json;
  }

  SalvarProgressoPrimeiroAcessoData({
    required this.firstAccessProgress_upsert,
  });
}

@immutable
class SalvarProgressoPrimeiroAcessoVariables {
  final String status;
  final bool onboardingVisto;
  late final Optional<Timestamp>completedAt;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarProgressoPrimeiroAcessoVariables.fromJson(Map<String, dynamic> json):
  
  status = nativeFromJson<String>(json['status']),
  onboardingVisto = nativeFromJson<bool>(json['onboardingVisto']) {
  
  
  
  
    completedAt = Optional.optional((json) => json['completedAt'] = Timestamp.fromJson(json['completedAt']), defaultSerializer);
    completedAt.value = json['completedAt'] == null ? null : Timestamp.fromJson(json['completedAt']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarProgressoPrimeiroAcessoVariables otherTyped = other as SalvarProgressoPrimeiroAcessoVariables;
    return status == otherTyped.status && 
    onboardingVisto == otherTyped.onboardingVisto && 
    completedAt == otherTyped.completedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([status.hashCode, onboardingVisto.hashCode, completedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['status'] = nativeToJson<String>(status);
    json['onboardingVisto'] = nativeToJson<bool>(onboardingVisto);
    if(completedAt.state == OptionalState.set) {
      json['completedAt'] = completedAt.toJson();
    }
    return json;
  }

  SalvarProgressoPrimeiroAcessoVariables({
    required this.status,
    required this.onboardingVisto,
    required this.completedAt,
  });
}

