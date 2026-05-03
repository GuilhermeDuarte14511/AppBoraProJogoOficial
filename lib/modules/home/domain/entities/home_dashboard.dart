import 'package:equatable/equatable.dart';

class HomeDashboard extends Equatable {
  const HomeDashboard({
    required this.usuarioId,
    required this.nomeUsuario,
    this.fotoUrl,
    required this.overall,
    required this.posicao,
    required this.gols,
    required this.jogos,
    required this.assistencias,
    this.proximoJogoId,
    required this.proximoJogoTitulo,
    required this.proximoJogoLocal,
    required this.proximoJogoData,
    required this.confirmados,
    required this.limiteJogadores,
    required this.presencaConfirmada,
    required this.financeiroEmDia,
    required this.rankingPosicao,
    required this.evolucaoOverallMes,
    required this.hasNotification,
  });

  final String usuarioId;
  final String nomeUsuario;
  final String? fotoUrl;
  final int overall;
  final String posicao;
  final int gols;
  final int jogos;
  final int assistencias;
  final String? proximoJogoId;
  final String proximoJogoTitulo;
  final String proximoJogoLocal;
  final String proximoJogoData;
  final int confirmados;
  final int limiteJogadores;
  final bool presencaConfirmada;
  final bool financeiroEmDia;
  final int rankingPosicao;
  final int evolucaoOverallMes;
  final bool hasNotification;

  @override
  List<Object?> get props => [
    usuarioId,
    nomeUsuario,
    fotoUrl,
    overall,
    posicao,
    gols,
    jogos,
    assistencias,
    proximoJogoId,
    proximoJogoTitulo,
    proximoJogoLocal,
    proximoJogoData,
    confirmados,
    limiteJogadores,
    presencaConfirmada,
    financeiroEmDia,
    rankingPosicao,
    evolucaoOverallMes,
    hasNotification,
  ];
}
