import 'package:equatable/equatable.dart';

class ResumoEstatisticasJogador extends Equatable {
  const ResumoEstatisticasJogador({
    required this.usuarioId,
    required this.jogos,
    required this.gols,
    required this.assistencias,
    required this.vitorias,
    required this.melhoresDaPartida,
    required this.notaMedia,
    required this.cartoesAmarelos,
    required this.cartoesVermelhos,
  });

  final String usuarioId;
  final int jogos;
  final int gols;
  final int assistencias;
  final int vitorias;
  final int melhoresDaPartida;
  final double notaMedia;
  final int cartoesAmarelos;
  final int cartoesVermelhos;

  double get mediaGolsPorJogo => jogos == 0 ? 0 : gols / jogos;
  double get mediaAssistenciasPorJogo => jogos == 0 ? 0 : assistencias / jogos;
  double get aproveitamentoVitorias => jogos == 0 ? 0 : vitorias / jogos;

  ResumoEstatisticasJogador copyWith({
    String? usuarioId,
    int? jogos,
    int? gols,
    int? assistencias,
    int? vitorias,
    int? melhoresDaPartida,
    double? notaMedia,
    int? cartoesAmarelos,
    int? cartoesVermelhos,
  }) {
    return ResumoEstatisticasJogador(
      usuarioId: usuarioId ?? this.usuarioId,
      jogos: jogos ?? this.jogos,
      gols: gols ?? this.gols,
      assistencias: assistencias ?? this.assistencias,
      vitorias: vitorias ?? this.vitorias,
      melhoresDaPartida: melhoresDaPartida ?? this.melhoresDaPartida,
      notaMedia: notaMedia ?? this.notaMedia,
      cartoesAmarelos: cartoesAmarelos ?? this.cartoesAmarelos,
      cartoesVermelhos: cartoesVermelhos ?? this.cartoesVermelhos,
    );
  }

  @override
  List<Object?> get props => [
        usuarioId,
        jogos,
        gols,
        assistencias,
        vitorias,
        melhoresDaPartida,
        notaMedia,
        cartoesAmarelos,
        cartoesVermelhos,
      ];
}
