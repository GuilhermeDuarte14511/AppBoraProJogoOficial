part of 'bora.dart';

class SalvarCartinhaPrimeiroAcessoVariablesBuilder {
  String id;
  String nome;
  Optional<String> _apelido = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _fotoUrl = Optional.optional(nativeFromJson, nativeToJson);
  String posicao;
  String peDominante;
  Optional<int> _numeroCamisa = Optional.optional(nativeFromJson, nativeToJson);
  int overall;
  String nivelCarta;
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
  int jogos;
  int gols;
  int assistencias;
  int vitorias;
  double notaMedia;

  final FirebaseDataConnect _dataConnect;  SalvarCartinhaPrimeiroAcessoVariablesBuilder apelido(String? t) {
   _apelido.value = t;
   return this;
  }
  SalvarCartinhaPrimeiroAcessoVariablesBuilder fotoUrl(String? t) {
   _fotoUrl.value = t;
   return this;
  }
  SalvarCartinhaPrimeiroAcessoVariablesBuilder numeroCamisa(int? t) {
   _numeroCamisa.value = t;
   return this;
  }

  SalvarCartinhaPrimeiroAcessoVariablesBuilder(this._dataConnect, {required  this.id,required  this.nome,required  this.posicao,required  this.peDominante,required  this.overall,required  this.nivelCarta,required  this.ritmo,required  this.finalizacao,required  this.passe,required  this.drible,required  this.defesa,required  this.fisico,required  this.reflexo,required  this.posicionamento,required  this.saidaBola,required  this.agilidade,required  this.jogos,required  this.gols,required  this.assistencias,required  this.vitorias,required  this.notaMedia,});
  Deserializer<SalvarCartinhaPrimeiroAcessoData> dataDeserializer = (dynamic json)  => SalvarCartinhaPrimeiroAcessoData.fromJson(jsonDecode(json));
  Serializer<SalvarCartinhaPrimeiroAcessoVariables> varsSerializer = (SalvarCartinhaPrimeiroAcessoVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SalvarCartinhaPrimeiroAcessoData, SalvarCartinhaPrimeiroAcessoVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SalvarCartinhaPrimeiroAcessoData, SalvarCartinhaPrimeiroAcessoVariables> ref() {
    SalvarCartinhaPrimeiroAcessoVariables vars= SalvarCartinhaPrimeiroAcessoVariables(id: id,nome: nome,apelido: _apelido,fotoUrl: _fotoUrl,posicao: posicao,peDominante: peDominante,numeroCamisa: _numeroCamisa,overall: overall,nivelCarta: nivelCarta,ritmo: ritmo,finalizacao: finalizacao,passe: passe,drible: drible,defesa: defesa,fisico: fisico,reflexo: reflexo,posicionamento: posicionamento,saidaBola: saidaBola,agilidade: agilidade,jogos: jogos,gols: gols,assistencias: assistencias,vitorias: vitorias,notaMedia: notaMedia,);
    return _dataConnect.mutation("SalvarCartinhaPrimeiroAcesso", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert {
  final String id;
  SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert otherTyped = other as SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert({
    required this.id,
  });
}

@immutable
class SalvarCartinhaPrimeiroAcessoData {
  final SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert cartinhaJogador_upsert;
  SalvarCartinhaPrimeiroAcessoData.fromJson(dynamic json):
  
  cartinhaJogador_upsert = SalvarCartinhaPrimeiroAcessoCartinhaJogadorUpsert.fromJson(json['cartinhaJogador_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarCartinhaPrimeiroAcessoData otherTyped = other as SalvarCartinhaPrimeiroAcessoData;
    return cartinhaJogador_upsert == otherTyped.cartinhaJogador_upsert;
    
  }
  @override
  int get hashCode => cartinhaJogador_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['cartinhaJogador_upsert'] = cartinhaJogador_upsert.toJson();
    return json;
  }

  SalvarCartinhaPrimeiroAcessoData({
    required this.cartinhaJogador_upsert,
  });
}

@immutable
class SalvarCartinhaPrimeiroAcessoVariables {
  final String id;
  final String nome;
  late final Optional<String>apelido;
  late final Optional<String>fotoUrl;
  final String posicao;
  final String peDominante;
  late final Optional<int>numeroCamisa;
  final int overall;
  final String nivelCarta;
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
  final int jogos;
  final int gols;
  final int assistencias;
  final int vitorias;
  final double notaMedia;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SalvarCartinhaPrimeiroAcessoVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  posicao = nativeFromJson<String>(json['posicao']),
  peDominante = nativeFromJson<String>(json['peDominante']),
  overall = nativeFromJson<int>(json['overall']),
  nivelCarta = nativeFromJson<String>(json['nivelCarta']),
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
  jogos = nativeFromJson<int>(json['jogos']),
  gols = nativeFromJson<int>(json['gols']),
  assistencias = nativeFromJson<int>(json['assistencias']),
  vitorias = nativeFromJson<int>(json['vitorias']),
  notaMedia = nativeFromJson<double>(json['notaMedia']) {
  
  
  
  
    apelido = Optional.optional(nativeFromJson, nativeToJson);
    apelido.value = json['apelido'] == null ? null : nativeFromJson<String>(json['apelido']);
  
  
    fotoUrl = Optional.optional(nativeFromJson, nativeToJson);
    fotoUrl.value = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']);
  
  
  
  
    numeroCamisa = Optional.optional(nativeFromJson, nativeToJson);
    numeroCamisa.value = json['numeroCamisa'] == null ? null : nativeFromJson<int>(json['numeroCamisa']);
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SalvarCartinhaPrimeiroAcessoVariables otherTyped = other as SalvarCartinhaPrimeiroAcessoVariables;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    fotoUrl == otherTyped.fotoUrl && 
    posicao == otherTyped.posicao && 
    peDominante == otherTyped.peDominante && 
    numeroCamisa == otherTyped.numeroCamisa && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta && 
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
    jogos == otherTyped.jogos && 
    gols == otherTyped.gols && 
    assistencias == otherTyped.assistencias && 
    vitorias == otherTyped.vitorias && 
    notaMedia == otherTyped.notaMedia;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, apelido.hashCode, fotoUrl.hashCode, posicao.hashCode, peDominante.hashCode, numeroCamisa.hashCode, overall.hashCode, nivelCarta.hashCode, ritmo.hashCode, finalizacao.hashCode, passe.hashCode, drible.hashCode, defesa.hashCode, fisico.hashCode, reflexo.hashCode, posicionamento.hashCode, saidaBola.hashCode, agilidade.hashCode, jogos.hashCode, gols.hashCode, assistencias.hashCode, vitorias.hashCode, notaMedia.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    if(apelido.state == OptionalState.set) {
      json['apelido'] = apelido.toJson();
    }
    if(fotoUrl.state == OptionalState.set) {
      json['fotoUrl'] = fotoUrl.toJson();
    }
    json['posicao'] = nativeToJson<String>(posicao);
    json['peDominante'] = nativeToJson<String>(peDominante);
    if(numeroCamisa.state == OptionalState.set) {
      json['numeroCamisa'] = numeroCamisa.toJson();
    }
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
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
    json['jogos'] = nativeToJson<int>(jogos);
    json['gols'] = nativeToJson<int>(gols);
    json['assistencias'] = nativeToJson<int>(assistencias);
    json['vitorias'] = nativeToJson<int>(vitorias);
    json['notaMedia'] = nativeToJson<double>(notaMedia);
    return json;
  }

  SalvarCartinhaPrimeiroAcessoVariables({
    required this.id,
    required this.nome,
    required this.apelido,
    required this.fotoUrl,
    required this.posicao,
    required this.peDominante,
    required this.numeroCamisa,
    required this.overall,
    required this.nivelCarta,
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
    required this.jogos,
    required this.gols,
    required this.assistencias,
    required this.vitorias,
    required this.notaMedia,
  });
}

