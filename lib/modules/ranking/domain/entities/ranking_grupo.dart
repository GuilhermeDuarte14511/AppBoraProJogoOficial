import 'package:equatable/equatable.dart';

import 'ranking_item.dart';

class RankingGrupo extends Equatable {
  const RankingGrupo({
    required this.grupoId,
    required this.overall,
    required this.artilharia,
    required this.assistencias,
    required this.presencas,
    required this.vitorias,
    required this.melhoresDaPartida,
    required this.maiorEvolucao,
  });

  final String grupoId;
  final List<RankingItem> overall;
  final List<RankingItem> artilharia;
  final List<RankingItem> assistencias;
  final List<RankingItem> presencas;
  final List<RankingItem> vitorias;
  final List<RankingItem> melhoresDaPartida;
  final List<RankingItem> maiorEvolucao;

  bool get vazio {
    return overall.isEmpty &&
        artilharia.isEmpty &&
        assistencias.isEmpty &&
        presencas.isEmpty &&
        vitorias.isEmpty &&
        melhoresDaPartida.isEmpty &&
        maiorEvolucao.isEmpty;
  }

  RankingGrupo copyWith({
    String? grupoId,
    List<RankingItem>? overall,
    List<RankingItem>? artilharia,
    List<RankingItem>? assistencias,
    List<RankingItem>? presencas,
    List<RankingItem>? vitorias,
    List<RankingItem>? melhoresDaPartida,
    List<RankingItem>? maiorEvolucao,
  }) {
    return RankingGrupo(
      grupoId: grupoId ?? this.grupoId,
      overall: overall ?? this.overall,
      artilharia: artilharia ?? this.artilharia,
      assistencias: assistencias ?? this.assistencias,
      presencas: presencas ?? this.presencas,
      vitorias: vitorias ?? this.vitorias,
      melhoresDaPartida: melhoresDaPartida ?? this.melhoresDaPartida,
      maiorEvolucao: maiorEvolucao ?? this.maiorEvolucao,
    );
  }

  @override
  List<Object?> get props => [grupoId, overall, artilharia, assistencias, presencas, vitorias, melhoresDaPartida, maiorEvolucao];
}
