import 'package:firebase_data_connect/firebase_data_connect.dart';

import '../../../../core/data_connect/generated/bora.dart';

class DataConnectFirstAccessDataSource {
  DataConnectFirstAccessDataSource(FirebaseDataConnect dataConnect)
    : _connector = BoraConnector(dataConnect: dataConnect);

  final BoraConnector _connector;

  Future<ObterPrimeiroAcessoData> obterPrimeiroAcesso() async {
    final result = await _connector.obterPrimeiroAcesso().execute(
      fetchPolicy: QueryFetchPolicy.serverOnly,
    );
    return result.data;
  }

  Future<void> salvarProgresso({
    required String status,
    required bool onboardingVisto,
    DateTime? completedAt,
  }) async {
    final mutation = _connector.salvarProgressoPrimeiroAcesso(
      status: status,
      onboardingVisto: onboardingVisto,
    );
    if (completedAt != null) {
      mutation.completedAt(_timestampFromDate(completedAt));
    }
    await mutation.execute();
  }

  Future<void> salvarPerfilEsportivo({
    required String nome,
    required String apelido,
    required String email,
    String? telefone,
    String? fotoUrl,
    required String cidade,
    required String posicaoPrincipal,
    required String peDominante,
    int? numeroCamisa,
    required int nivelTecnicoInicial,
    required String tipoJogador,
    List<String> estilosDeJogo = const [],
    required int overall,
    required String nivelCarta,
  }) async {
    final mutation = _connector.salvarPerfilEsportivoPrimeiroAcesso(
      nome: nome,
      apelido: apelido,
      email: email,
      cidade: cidade,
      posicaoPrincipal: posicaoPrincipal,
      peDominante: peDominante,
      nivelTecnicoInicial: nivelTecnicoInicial,
      tipoJogador: tipoJogador,
      overall: overall,
      nivelCarta: nivelCarta,
    );
    mutation
      ..telefone(telefone)
      ..fotoUrl(fotoUrl)
      ..numeroCamisa(numeroCamisa)
      ..estilosDeJogo(estilosDeJogo);
    await mutation.execute();
  }

  Future<void> salvarPerfilTecnico({
    required int nivelTecnicoInicial,
    required String tipoJogador,
    required List<String> estilosDeJogo,
  }) async {
    await _connector
        .salvarPerfilTecnicoPrimeiroAcesso(
          nivelTecnicoInicial: nivelTecnicoInicial,
          tipoJogador: tipoJogador,
        )
        .estilosDeJogo(estilosDeJogo)
        .execute();
  }

  Future<void> salvarSkills({
    required String id,
    required int ritmo,
    required int finalizacao,
    required int passe,
    required int drible,
    required int defesa,
    required int fisico,
    required int reflexo,
    required int posicionamento,
    required int saidaBola,
    required int agilidade,
    required int overall,
    required String nivelCarta,
  }) async {
    await _connector
        .salvarSkillsPrimeiroAcesso(
          id: id,
          ritmo: ritmo,
          finalizacao: finalizacao,
          passe: passe,
          drible: drible,
          defesa: defesa,
          fisico: fisico,
          reflexo: reflexo,
          posicionamento: posicionamento,
          saidaBola: saidaBola,
          agilidade: agilidade,
          overall: overall,
          nivelCarta: nivelCarta,
        )
        .execute();
  }

  Future<void> salvarCartinha({
    required String id,
    required String nome,
    String? apelido,
    String? fotoUrl,
    required String posicao,
    required String peDominante,
    int? numeroCamisa,
    required int overall,
    required String nivelCarta,
    required int ritmo,
    required int finalizacao,
    required int passe,
    required int drible,
    required int defesa,
    required int fisico,
    required int reflexo,
    required int posicionamento,
    required int saidaBola,
    required int agilidade,
    required int jogos,
    required int gols,
    required int assistencias,
    required int vitorias,
    required double notaMedia,
  }) async {
    final mutation = _connector.salvarCartinhaPrimeiroAcesso(
      id: id,
      nome: nome,
      posicao: posicao,
      peDominante: peDominante,
      overall: overall,
      nivelCarta: nivelCarta,
      ritmo: ritmo,
      finalizacao: finalizacao,
      passe: passe,
      drible: drible,
      defesa: defesa,
      fisico: fisico,
      reflexo: reflexo,
      posicionamento: posicionamento,
      saidaBola: saidaBola,
      agilidade: agilidade,
      jogos: jogos,
      gols: gols,
      assistencias: assistencias,
      vitorias: vitorias,
      notaMedia: notaMedia,
    );
    mutation
      ..apelido(apelido)
      ..fotoUrl(fotoUrl)
      ..numeroCamisa(numeroCamisa);
    await mutation.execute();
  }

  Timestamp _timestampFromDate(DateTime date) {
    final utc = date.toUtc();
    final seconds = utc.millisecondsSinceEpoch ~/ 1000;
    final nanoseconds = (utc.microsecondsSinceEpoch % 1000000) * 1000;
    return Timestamp(nanoseconds, seconds);
  }
}
