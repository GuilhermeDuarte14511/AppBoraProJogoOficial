import 'package:equatable/equatable.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/value_objects/overall.dart';

class RankingItem extends Equatable {
  RankingItem({
    required this.usuarioId,
    required this.nome,
    this.apelido,
    this.fotoUrl,
    this.posicao,
    Object? overall,
    required this.posicaoRanking,
    required this.valor,
    required this.label,
    required this.destaque,
  }) : overall = _overallOrNull(overall);

  final String usuarioId;
  final String nome;
  final String? apelido;
  final String? fotoUrl;
  final PosicaoJogadorEnum? posicao;
  final Overall? overall;
  final int posicaoRanking;
  final int valor;
  final String label;
  final bool destaque;

  String get nomeExibicao => apelido?.trim().isNotEmpty == true ? apelido! : nome;

  RankingItem copyWith({
    String? usuarioId,
    String? nome,
    String? apelido,
    String? fotoUrl,
    PosicaoJogadorEnum? posicao,
    Object? overall,
    int? posicaoRanking,
    int? valor,
    String? label,
    bool? destaque,
  }) {
    return RankingItem(
      usuarioId: usuarioId ?? this.usuarioId,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      posicao: posicao ?? this.posicao,
      overall: overall ?? this.overall,
      posicaoRanking: posicaoRanking ?? this.posicaoRanking,
      valor: valor ?? this.valor,
      label: label ?? this.label,
      destaque: destaque ?? this.destaque,
    );
  }

  static Overall? _overallOrNull(Object? value) {
    if (value == null) return null;
    if (value is Overall) return value;
    if (value is int) return Overall(value);
    throw ArgumentError.value(value, 'overall', 'overall must be Overall or int.');
  }

  @override
  List<Object?> get props => [usuarioId, nome, apelido, fotoUrl, posicao, overall, posicaoRanking, valor, label, destaque];
}
