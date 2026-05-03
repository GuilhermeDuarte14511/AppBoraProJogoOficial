import '../../../usuarios/domain/entities/usuario.dart';

class RankingEntry {
  const RankingEntry({
    required this.usuario,
    required this.posicao,
    required this.pontos,
    required this.gols,
    required this.assistencias,
    required this.jogos,
  });

  final Usuario usuario;
  final int posicao;
  final int pontos;
  final int gols;
  final int assistencias;
  final int jogos;

  String get apelido => usuario.apelido;
  int get overall => usuario.overall;
}
