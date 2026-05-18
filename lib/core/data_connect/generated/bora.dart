library bora_jogo_data_connect;
import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

part 'registrar_pagamento_manual.dart';

part 'salvar_perfil_usuario_basico.dart';

part 'confirmar_presenca_jogo.dart';

part 'cancelar_presenca_jogo.dart';

part 'salvar_progresso_primeiro_acesso.dart';

part 'salvar_perfil_esportivo_primeiro_acesso.dart';

part 'salvar_perfil_tecnico_primeiro_acesso.dart';

part 'salvar_skills_primeiro_acesso.dart';

part 'salvar_cartinha_primeiro_acesso.dart';

part 'listar_meus_grupos.dart';

part 'listar_minhas_estatisticas.dart';

part 'buscar_grupo.dart';

part 'listar_partidas_do_grupo.dart';

part 'listar_jogadores_da_partida.dart';

part 'listar_ranking_basico.dart';

part 'obter_primeiro_acesso.dart';

part 'buscar_partidas_publicas.dart';







class BoraConnector {
  
  
  RegistrarPagamentoManualVariablesBuilder registrarPagamentoManual ({required String id, required String grupoId, required String usuarioId, required String competencia, required int valorCentavos, required String metodoPagamento, required String caixaMovimentacaoId, }) {
    return RegistrarPagamentoManualVariablesBuilder(dataConnect, id: id,grupoId: grupoId,usuarioId: usuarioId,competencia: competencia,valorCentavos: valorCentavos,metodoPagamento: metodoPagamento,caixaMovimentacaoId: caixaMovimentacaoId,);
  }
  
  
  SalvarPerfilUsuarioBasicoVariablesBuilder salvarPerfilUsuarioBasico ({required String nome, required String apelido, required String email, required String cidade, required String posicaoPrincipal, required String peDominante, required int nivelTecnicoInicial, required int overall, required String nivelCarta, }) {
    return SalvarPerfilUsuarioBasicoVariablesBuilder(dataConnect, nome: nome,apelido: apelido,email: email,cidade: cidade,posicaoPrincipal: posicaoPrincipal,peDominante: peDominante,nivelTecnicoInicial: nivelTecnicoInicial,overall: overall,nivelCarta: nivelCarta,);
  }
  
  
  ConfirmarPresencaJogoVariablesBuilder confirmarPresencaJogo ({required String id, required String partidaId, }) {
    return ConfirmarPresencaJogoVariablesBuilder(dataConnect, id: id,partidaId: partidaId,);
  }
  
  
  CancelarPresencaJogoVariablesBuilder cancelarPresencaJogo ({required String id, required String partidaId, }) {
    return CancelarPresencaJogoVariablesBuilder(dataConnect, id: id,partidaId: partidaId,);
  }
  
  
  SalvarProgressoPrimeiroAcessoVariablesBuilder salvarProgressoPrimeiroAcesso ({required String status, required bool onboardingVisto, }) {
    return SalvarProgressoPrimeiroAcessoVariablesBuilder(dataConnect, status: status,onboardingVisto: onboardingVisto,);
  }
  
  
  SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder salvarPerfilEsportivoPrimeiroAcesso ({required String nome, required String apelido, required String email, required String cidade, required String posicaoPrincipal, required String peDominante, required int nivelTecnicoInicial, required String tipoJogador, required int overall, required String nivelCarta, }) {
    return SalvarPerfilEsportivoPrimeiroAcessoVariablesBuilder(dataConnect, nome: nome,apelido: apelido,email: email,cidade: cidade,posicaoPrincipal: posicaoPrincipal,peDominante: peDominante,nivelTecnicoInicial: nivelTecnicoInicial,tipoJogador: tipoJogador,overall: overall,nivelCarta: nivelCarta,);
  }
  
  
  SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder salvarPerfilTecnicoPrimeiroAcesso ({required int nivelTecnicoInicial, required String tipoJogador, }) {
    return SalvarPerfilTecnicoPrimeiroAcessoVariablesBuilder(dataConnect, nivelTecnicoInicial: nivelTecnicoInicial,tipoJogador: tipoJogador,);
  }
  
  
  SalvarSkillsPrimeiroAcessoVariablesBuilder salvarSkillsPrimeiroAcesso ({required String id, required int ritmo, required int finalizacao, required int passe, required int drible, required int defesa, required int fisico, required int reflexo, required int posicionamento, required int saidaBola, required int agilidade, required int overall, required String nivelCarta, }) {
    return SalvarSkillsPrimeiroAcessoVariablesBuilder(dataConnect, id: id,ritmo: ritmo,finalizacao: finalizacao,passe: passe,drible: drible,defesa: defesa,fisico: fisico,reflexo: reflexo,posicionamento: posicionamento,saidaBola: saidaBola,agilidade: agilidade,overall: overall,nivelCarta: nivelCarta,);
  }
  
  
  SalvarCartinhaPrimeiroAcessoVariablesBuilder salvarCartinhaPrimeiroAcesso ({required String id, required String nome, required String posicao, required String peDominante, required int overall, required String nivelCarta, required int ritmo, required int finalizacao, required int passe, required int drible, required int defesa, required int fisico, required int reflexo, required int posicionamento, required int saidaBola, required int agilidade, required int jogos, required int gols, required int assistencias, required int vitorias, required double notaMedia, }) {
    return SalvarCartinhaPrimeiroAcessoVariablesBuilder(dataConnect, id: id,nome: nome,posicao: posicao,peDominante: peDominante,overall: overall,nivelCarta: nivelCarta,ritmo: ritmo,finalizacao: finalizacao,passe: passe,drible: drible,defesa: defesa,fisico: fisico,reflexo: reflexo,posicionamento: posicionamento,saidaBola: saidaBola,agilidade: agilidade,jogos: jogos,gols: gols,assistencias: assistencias,vitorias: vitorias,notaMedia: notaMedia,);
  }
  
  
  ListarMeusGruposVariablesBuilder listarMeusGrupos () {
    return ListarMeusGruposVariablesBuilder(dataConnect, );
  }
  
  
  ListarMinhasEstatisticasVariablesBuilder listarMinhasEstatisticas () {
    return ListarMinhasEstatisticasVariablesBuilder(dataConnect, );
  }
  
  
  BuscarGrupoVariablesBuilder buscarGrupo ({required String grupoId, }) {
    return BuscarGrupoVariablesBuilder(dataConnect, grupoId: grupoId,);
  }
  
  
  ListarPartidasDoGrupoVariablesBuilder listarPartidasDoGrupo ({required String grupoId, }) {
    return ListarPartidasDoGrupoVariablesBuilder(dataConnect, grupoId: grupoId,);
  }
  
  
  ListarJogadoresDaPartidaVariablesBuilder listarJogadoresDaPartida ({required String partidaId, }) {
    return ListarJogadoresDaPartidaVariablesBuilder(dataConnect, partidaId: partidaId,);
  }
  
  
  ListarRankingBasicoVariablesBuilder listarRankingBasico ({required String grupoId, }) {
    return ListarRankingBasicoVariablesBuilder(dataConnect, grupoId: grupoId,);
  }
  
  
  ObterPrimeiroAcessoVariablesBuilder obterPrimeiroAcesso () {
    return ObterPrimeiroAcessoVariablesBuilder(dataConnect, );
  }
  
  
  BuscarPartidasPublicasVariablesBuilder buscarPartidasPublicas () {
    return BuscarPartidasPublicasVariablesBuilder(dataConnect, );
  }
  

  static ConnectorConfig connectorConfig = ConnectorConfig(
    'southamerica-east1',
    'bora',
    'bora-jogo',
  );

  BoraConnector({required this.dataConnect});
  static BoraConnector get instance {
    
    CacheSettings cacheSettings = CacheSettings(
      maxAge: Duration(milliseconds:0),
      storage: CacheStorage.memory,
    );
    
    return BoraConnector(
        dataConnect: FirebaseDataConnect.instanceFor(
            connectorConfig: connectorConfig,
            
            cacheSettings: cacheSettings,
            
            sdkType: CallerSDKType.generated));
  }

  FirebaseDataConnect dataConnect;
}
