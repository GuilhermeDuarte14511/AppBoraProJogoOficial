part of 'bora.dart';

class ObterPrimeiroAcessoVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ObterPrimeiroAcessoVariablesBuilder(this._dataConnect, );
  Deserializer<ObterPrimeiroAcessoData> dataDeserializer = (dynamic json)  => ObterPrimeiroAcessoData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ObterPrimeiroAcessoData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ObterPrimeiroAcessoData, void> ref() {
    
    return _dataConnect.query("ObterPrimeiroAcesso", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ObterPrimeiroAcessoProgress {
  final String id;
  final String usuarioId;
  final String status;
  final bool onboardingVisto;
  final Timestamp startedAt;
  final Timestamp? completedAt;
  ObterPrimeiroAcessoProgress.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  usuarioId = nativeFromJson<String>(json['usuarioId']),
  status = nativeFromJson<String>(json['status']),
  onboardingVisto = nativeFromJson<bool>(json['onboardingVisto']),
  startedAt = Timestamp.fromJson(json['startedAt']),
  completedAt = json['completedAt'] == null ? null : Timestamp.fromJson(json['completedAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ObterPrimeiroAcessoProgress otherTyped = other as ObterPrimeiroAcessoProgress;
    return id == otherTyped.id && 
    usuarioId == otherTyped.usuarioId && 
    status == otherTyped.status && 
    onboardingVisto == otherTyped.onboardingVisto && 
    startedAt == otherTyped.startedAt && 
    completedAt == otherTyped.completedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, usuarioId.hashCode, status.hashCode, onboardingVisto.hashCode, startedAt.hashCode, completedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
    json['status'] = nativeToJson<String>(status);
    json['onboardingVisto'] = nativeToJson<bool>(onboardingVisto);
    json['startedAt'] = startedAt.toJson();
    if (completedAt != null) {
      json['completedAt'] = completedAt!.toJson();
    }
    return json;
  }

  ObterPrimeiroAcessoProgress({
    required this.id,
    required this.usuarioId,
    required this.status,
    required this.onboardingVisto,
    required this.startedAt,
    this.completedAt,
  });
}

@immutable
class ObterPrimeiroAcessoUsuario {
  final String id;
  final String nome;
  final String apelido;
  final String email;
  final String? telefone;
  final String? fotoUrl;
  final String cidade;
  final String posicaoPrincipal;
  final String peDominante;
  final int nivelTecnicoInicial;
  final String tipoJogador;
  final List<String>? estilosDeJogo;
  final int? numeroCamisa;
  final int overall;
  final String nivelCarta;
  ObterPrimeiroAcessoUsuario.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  nome = nativeFromJson<String>(json['nome']),
  apelido = nativeFromJson<String>(json['apelido']),
  email = nativeFromJson<String>(json['email']),
  telefone = json['telefone'] == null ? null : nativeFromJson<String>(json['telefone']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  cidade = nativeFromJson<String>(json['cidade']),
  posicaoPrincipal = nativeFromJson<String>(json['posicaoPrincipal']),
  peDominante = nativeFromJson<String>(json['peDominante']),
  nivelTecnicoInicial = nativeFromJson<int>(json['nivelTecnicoInicial']),
  tipoJogador = nativeFromJson<String>(json['tipoJogador']),
  estilosDeJogo = json['estilosDeJogo'] == null ? null : (json['estilosDeJogo'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
  numeroCamisa = json['numeroCamisa'] == null ? null : nativeFromJson<int>(json['numeroCamisa']),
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

    final ObterPrimeiroAcessoUsuario otherTyped = other as ObterPrimeiroAcessoUsuario;
    return id == otherTyped.id && 
    nome == otherTyped.nome && 
    apelido == otherTyped.apelido && 
    email == otherTyped.email && 
    telefone == otherTyped.telefone && 
    fotoUrl == otherTyped.fotoUrl && 
    cidade == otherTyped.cidade && 
    posicaoPrincipal == otherTyped.posicaoPrincipal && 
    peDominante == otherTyped.peDominante && 
    nivelTecnicoInicial == otherTyped.nivelTecnicoInicial && 
    tipoJogador == otherTyped.tipoJogador && 
    estilosDeJogo == otherTyped.estilosDeJogo && 
    numeroCamisa == otherTyped.numeroCamisa && 
    overall == otherTyped.overall && 
    nivelCarta == otherTyped.nivelCarta;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, nome.hashCode, apelido.hashCode, email.hashCode, telefone.hashCode, fotoUrl.hashCode, cidade.hashCode, posicaoPrincipal.hashCode, peDominante.hashCode, nivelTecnicoInicial.hashCode, tipoJogador.hashCode, estilosDeJogo.hashCode, numeroCamisa.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['nome'] = nativeToJson<String>(nome);
    json['apelido'] = nativeToJson<String>(apelido);
    json['email'] = nativeToJson<String>(email);
    if (telefone != null) {
      json['telefone'] = nativeToJson<String?>(telefone);
    }
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['cidade'] = nativeToJson<String>(cidade);
    json['posicaoPrincipal'] = nativeToJson<String>(posicaoPrincipal);
    json['peDominante'] = nativeToJson<String>(peDominante);
    json['nivelTecnicoInicial'] = nativeToJson<int>(nivelTecnicoInicial);
    json['tipoJogador'] = nativeToJson<String>(tipoJogador);
    if (estilosDeJogo != null) {
      json['estilosDeJogo'] = estilosDeJogo?.map((e) => nativeToJson<String>(e)).toList();
    }
    if (numeroCamisa != null) {
      json['numeroCamisa'] = nativeToJson<int?>(numeroCamisa);
    }
    json['overall'] = nativeToJson<int>(overall);
    json['nivelCarta'] = nativeToJson<String>(nivelCarta);
    return json;
  }

  ObterPrimeiroAcessoUsuario({
    required this.id,
    required this.nome,
    required this.apelido,
    required this.email,
    this.telefone,
    this.fotoUrl,
    required this.cidade,
    required this.posicaoPrincipal,
    required this.peDominante,
    required this.nivelTecnicoInicial,
    required this.tipoJogador,
    this.estilosDeJogo,
    this.numeroCamisa,
    required this.overall,
    required this.nivelCarta,
  });
}

@immutable
class ObterPrimeiroAcessoSkills {
  final String id;
  final String usuarioId;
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
  ObterPrimeiroAcessoSkills.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  usuarioId = nativeFromJson<String>(json['usuarioId']),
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

    final ObterPrimeiroAcessoSkills otherTyped = other as ObterPrimeiroAcessoSkills;
    return id == otherTyped.id && 
    usuarioId == otherTyped.usuarioId && 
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
  int get hashCode => Object.hashAll([id.hashCode, usuarioId.hashCode, ritmo.hashCode, finalizacao.hashCode, passe.hashCode, drible.hashCode, defesa.hashCode, fisico.hashCode, reflexo.hashCode, posicionamento.hashCode, saidaBola.hashCode, agilidade.hashCode, overall.hashCode, nivelCarta.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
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

  ObterPrimeiroAcessoSkills({
    required this.id,
    required this.usuarioId,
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

@immutable
class ObterPrimeiroAcessoCartinhas {
  final String id;
  final String usuarioId;
  final String nome;
  final String? apelido;
  final String? fotoUrl;
  final String posicao;
  final String peDominante;
  final int? numeroCamisa;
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
  final Timestamp createdAt;
  ObterPrimeiroAcessoCartinhas.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  usuarioId = nativeFromJson<String>(json['usuarioId']),
  nome = nativeFromJson<String>(json['nome']),
  apelido = json['apelido'] == null ? null : nativeFromJson<String>(json['apelido']),
  fotoUrl = json['fotoUrl'] == null ? null : nativeFromJson<String>(json['fotoUrl']),
  posicao = nativeFromJson<String>(json['posicao']),
  peDominante = nativeFromJson<String>(json['peDominante']),
  numeroCamisa = json['numeroCamisa'] == null ? null : nativeFromJson<int>(json['numeroCamisa']),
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
  notaMedia = nativeFromJson<double>(json['notaMedia']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ObterPrimeiroAcessoCartinhas otherTyped = other as ObterPrimeiroAcessoCartinhas;
    return id == otherTyped.id && 
    usuarioId == otherTyped.usuarioId && 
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
    notaMedia == otherTyped.notaMedia && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, usuarioId.hashCode, nome.hashCode, apelido.hashCode, fotoUrl.hashCode, posicao.hashCode, peDominante.hashCode, numeroCamisa.hashCode, overall.hashCode, nivelCarta.hashCode, ritmo.hashCode, finalizacao.hashCode, passe.hashCode, drible.hashCode, defesa.hashCode, fisico.hashCode, reflexo.hashCode, posicionamento.hashCode, saidaBola.hashCode, agilidade.hashCode, jogos.hashCode, gols.hashCode, assistencias.hashCode, vitorias.hashCode, notaMedia.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['usuarioId'] = nativeToJson<String>(usuarioId);
    json['nome'] = nativeToJson<String>(nome);
    if (apelido != null) {
      json['apelido'] = nativeToJson<String?>(apelido);
    }
    if (fotoUrl != null) {
      json['fotoUrl'] = nativeToJson<String?>(fotoUrl);
    }
    json['posicao'] = nativeToJson<String>(posicao);
    json['peDominante'] = nativeToJson<String>(peDominante);
    if (numeroCamisa != null) {
      json['numeroCamisa'] = nativeToJson<int?>(numeroCamisa);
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
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  ObterPrimeiroAcessoCartinhas({
    required this.id,
    required this.usuarioId,
    required this.nome,
    this.apelido,
    this.fotoUrl,
    required this.posicao,
    required this.peDominante,
    this.numeroCamisa,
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
    required this.createdAt,
  });
}

@immutable
class ObterPrimeiroAcessoData {
  final ObterPrimeiroAcessoProgress? progress;
  final ObterPrimeiroAcessoUsuario? usuario;
  final List<ObterPrimeiroAcessoSkills> skills;
  final List<ObterPrimeiroAcessoCartinhas> cartinhas;
  ObterPrimeiroAcessoData.fromJson(dynamic json):
  
  progress = json['progress'] == null ? null : ObterPrimeiroAcessoProgress.fromJson(json['progress']),
  usuario = json['usuario'] == null ? null : ObterPrimeiroAcessoUsuario.fromJson(json['usuario']),
  skills = (json['skills'] as List<dynamic>)
        .map((e) => ObterPrimeiroAcessoSkills.fromJson(e))
        .toList(),
  cartinhas = (json['cartinhas'] as List<dynamic>)
        .map((e) => ObterPrimeiroAcessoCartinhas.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ObterPrimeiroAcessoData otherTyped = other as ObterPrimeiroAcessoData;
    return progress == otherTyped.progress && 
    usuario == otherTyped.usuario && 
    skills == otherTyped.skills && 
    cartinhas == otherTyped.cartinhas;
    
  }
  @override
  int get hashCode => Object.hashAll([progress.hashCode, usuario.hashCode, skills.hashCode, cartinhas.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (progress != null) {
      json['progress'] = progress!.toJson();
    }
    if (usuario != null) {
      json['usuario'] = usuario!.toJson();
    }
    json['skills'] = skills.map((e) => e.toJson()).toList();
    json['cartinhas'] = cartinhas.map((e) => e.toJson()).toList();
    return json;
  }

  ObterPrimeiroAcessoData({
    this.progress,
    this.usuario,
    required this.skills,
    required this.cartinhas,
  });
}

