part of 'bora.dart';

class SalvarSkillsPrimeiroAcessoVariablesBuilder {
  String id;
  int ritmo;
  int finalizacao;
  int passe;
  int drible;
  int defesa;
  int fisico;
  int reflexo;
  int posicionamento;
  int saidaBola;
  int agilidade;
  int overall;
  String nivelCarta;

  final FirebaseDataConnect _dataConnect;
  SalvarSkillsPrimeiroAcessoVariablesBuilder(this._dataConnect, {required  this.id,required  this.ritmo,required  this.finalizacao,required  this.passe,required  this.drible,required  this.defesa,required  this.fisico,required  this.reflexo,required  this.posicionamento,required  this.saidaBola,required  this.agilidade,required  this.overall,required  this.nivelCarta,});
  Deserializer<SalvarSkillsPrimeiroAcessoData> dataDeserializer = (dynamic json)  => SalvarSkillsPrimeiroAcessoData.fromJson(jsonDecode(json));
  Serializer<SalvarSkillsPrimeiroAcessoVariables> varsSerializer = (SalvarSkillsPrimeiroAcessoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarSkillsPrimeiroAcessoData, SalvarSkillsPrimeiroAcessoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarSkillsPrimeiroAcessoData, SalvarSkillsPrimeiroAcessoVariables> ref() {
    SalvarSkillsPrimeiroAcessoVariables vars= SalvarSkillsPrimeiroAcessoVariables(id: id,ritmo: ritmo,finalizacao: finalizacao,passe: passe,drible: drible,defesa: defesa,fisico: fisico,reflexo: reflexo,posicionamento: posicionamento,saidaBola: saidaBola,agilidade: agilidade,overall: overall,nivelCarta: nivelCarta,);
    return _dataConnect.mutation("SalvarSkillsPrimeiroAcesso", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarSkillsPrimeiroAcessoJogadorSkillUpsert {
  final String id;
  SalvarSkillsPrimeiroAcessoJogadorSkillUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarSkillsPrimeiroAcessoJogadorSkillUpsert otherTyped = other as SalvarSkillsPrimeiroAcessoJogadorSkillUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarSkillsPrimeiroAcessoJogadorSkillUpsert({
    required this.id,
  });
}

@immutable
class SalvarSkillsPrimeiroAcessoData {
  final SalvarSkillsPrimeiroAcessoJogadorSkillUpsert jogadorSkill_upsert;
  SalvarSkillsPrimeiroAcessoData.fromJson(dynamic json):
  
  jogadorSkill_upsert = SalvarSkillsPrimeiroAcessoJogadorSkillUpsert.fromJson(json['jogadorSkill_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarSkillsPrimeiroAcessoData otherTyped = other as SalvarSkillsPrimeiroAcessoData;
    return jogadorSkill_upsert == otherTyped.jogadorSkill_upsert;
    
  }
  @override
  int get hashCode => jogadorSkill_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['jogadorSkill_upsert'] = jogadorSkill_upsert.toJson();
    return json;
  }

  SalvarSkillsPrimeiroAcessoData({
    required this.jogadorSkill_upsert,
  });
}

@immutable
class SalvarSkillsPrimeiroAcessoVariables {
  final String id;
  final int ritmo;
  final int finalizacao;
  final int passe;
  final int drible;
  final int defesa;
  final int fisico;
  final int reflexo;
  final int posicionamento;
  final int saidaBola;
  final int agilidade;
  final int overall;
  final String nivelCarta;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarSkillsPrimeiroAcessoVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  ritmo = nativeFromJson<int>(json['ritmo']),
  finalizacao = nativeFromJson<int>(json['finalizacao']),
  passe = nativeFromJson<int>(json['passe']),
  drible = nativeFromJson<int>(json['drible']),
  defesa = nativeFromJson<int>(json['defesa']),
  fisico = nativeFromJson<int>(json['fisico']),
  reflexo = nativeFromJson<int>(json['reflexo']),
  posicionamento = nativeFromJson<int>(json['posicionamento']),
  saidaBola = nativeFromJson<int>(json['saidaBola']),
  agilidade = nativeFromJson<int>(json['agilidade']),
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

    final SalvarSkillsPrimeiroAcessoVariables otherTyped = other as SalvarSkillsPrimeiroAcessoVariables;
    return id == otherTyped.id && 
    ritmo == otherTyped.ritmo && 
    finalizacao == otherTyped.finalizacao && 
    passe == otherTyped.passe && 
    drible == otherTyped.drible && 
    defesa == otherTyped.defesa && 
    fisico == otherTyped.fisico && 
    reflexo == otherTyped.reflexo && 
    posicionamento == otherTyped.posicionamento && 
    saidaBola == otherTyped.saidaBola && 
    agilidade == otherTyped.agilidade && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, ritmo.hashCode, finalizacao.hashCode, passe.hashCode, drible.hashCode, defesa.hashCode, fisico.hashCode, reflexo.hashCode, posicionamento.hashCode, saidaBola.hashCode, agilidade.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['ritmo'] = nativeToJson<int>(ritmo);
    json['finalizacao'] = nativeToJson<int>(finalizacao);
    json['passe'] = nativeToJson<int>(passe);
    json['drible'] = nativeToJson<int>(drible);
    json['defesa'] = nativeToJson<int>(defesa);
    json['fisico'] = nativeToJson<int>(fisico);
    json['reflexo'] = nativeToJson<int>(reflexo);
    json['posicionamento'] = nativeToJson<int>(posicionamento);
    json['saidaBola'] = nativeToJson<int>(saidaBola);
    json['agilidade'] = nativeToJson<int>(agilidade);
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  SalvarSkillsPrimeiroAcessoVariables({
    required this.id,
    required this.ritmo,
    required this.finalizacao,
    required this.passe,
    required this.drible,
    required this.defesa,
    required this.fisico,
    required this.reflexo,
    required this.posicionamento,
    required this.saidaBola,
    required this.agilidade,
    required this.overall,
    required this.nivelCarta,
  });
}

