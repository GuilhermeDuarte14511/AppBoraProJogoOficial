import 'package:equatable/equatable.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/value_objects/overall.dart';
import 'jogador_skills.dart';

class CartinhaJogador extends Equatable {
  const CartinhaJogador({
    required this.usuarioId,
    required this.nome,
    this.apelido,
    this.fotoUrl,
    required this.posicao,
    this.peDominante,
    this.numeroCamisa,
    required this.skills,
    required this.jogos,
    required this.gols,
    required this.assistencias,
    required this.vitorias,
    required this.notaMedia,
    required this.melhoresDaPartida,
  });

  final String usuarioId;
  final String nome;
  final String? apelido;
  final String? fotoUrl;
  final PosicaoJogadorEnum posicao;
  final PeDominanteEnum? peDominante;
  final int? numeroCamisa;
  final JogadorSkills skills;
  final int jogos;
  final int gols;
  final int assistencias;
  final int vitorias;
  final double notaMedia;
  final int melhoresDaPartida;

  String get nomeExibicao => apelido?.trim().isNotEmpty == true ? apelido! : nome;
  Overall get overall => skills.overall;
  NivelCartaEnum get nivelCarta => skills.nivelCarta;
  bool get isGoleiro => posicao == PosicaoJogadorEnum.goleiro;

  CartinhaJogador copyWith({
    String? usuarioId,
    String? nome,
    String? apelido,
    String? fotoUrl,
    PosicaoJogadorEnum? posicao,
    PeDominanteEnum? peDominante,
    int? numeroCamisa,
    JogadorSkills? skills,
    int? jogos,
    int? gols,
    int? assistencias,
    int? vitorias,
    double? notaMedia,
    int? melhoresDaPartida,
  }) {
    return CartinhaJogador(
      usuarioId: usuarioId ?? this.usuarioId,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      posicao: posicao ?? this.posicao,
      peDominante: peDominante ?? this.peDominante,
      numeroCamisa: numeroCamisa ?? this.numeroCamisa,
      skills: skills ?? this.skills,
      jogos: jogos ?? this.jogos,
      gols: gols ?? this.gols,
      assistencias: assistencias ?? this.assistencias,
      vitorias: vitorias ?? this.vitorias,
      notaMedia: notaMedia ?? this.notaMedia,
      melhoresDaPartida: melhoresDaPartida ?? this.melhoresDaPartida,
    );
  }

  @override
  List<Object?> get props => [
        usuarioId,
        nome,
        apelido,
        fotoUrl,
        posicao,
        peDominante,
        numeroCamisa,
        skills,
        jogos,
        gols,
        assistencias,
        vitorias,
        notaMedia,
        melhoresDaPartida,
      ];
}
