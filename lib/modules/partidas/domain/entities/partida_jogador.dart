import 'package:equatable/equatable.dart';

import '../../../../core/enums/origem_jogador_partida_enum.dart';
import '../../../../core/enums/status_presenca_enum.dart';

class PartidaJogador extends Equatable {
  const PartidaJogador({
    required this.id,
    required this.partidaId,
    required this.usuarioId,
    required this.statusPresenca,
    required this.origem,
    required this.ordemListaEspera,
    required this.confirmadoEm,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PartidaJogador.fake({
    String usuarioId = 'u1',
    StatusPresencaEnum statusPresenca = StatusPresencaEnum.confirmado,
  }) {
    final now = DateTime(2026, 4, 30, 20);
    return PartidaJogador(
      id: 'pj-$usuarioId',
      partidaId: 'p1',
      usuarioId: usuarioId,
      statusPresenca: statusPresenca,
      origem: OrigemJogadorPartidaEnum.mensalista,
      ordemListaEspera: null,
      confirmadoEm: now,
      createdAt: now,
      updatedAt: now,
    );
  }

  final String id;
  final String partidaId;
  final String usuarioId;
  final StatusPresencaEnum statusPresenca;
  final OrigemJogadorPartidaEnum origem;
  final int? ordemListaEspera;
  final DateTime? confirmadoEm;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get confirmado => statusPresenca == StatusPresencaEnum.confirmado;
  bool get emListaEspera => statusPresenca == StatusPresencaEnum.listaEspera;
  bool get pendenteAprovacao => statusPresenca == StatusPresencaEnum.pendenteAprovacao;

  PartidaJogador confirmar() => copyWith(statusPresenca: StatusPresencaEnum.confirmado, confirmadoEm: DateTime.now(), ordemListaEspera: null);

  PartidaJogador marcarNaoVai() => copyWith(statusPresenca: StatusPresencaEnum.naoVai, updatedAt: DateTime.now());

  PartidaJogador marcarTalvez() => copyWith(statusPresenca: StatusPresencaEnum.talvez, updatedAt: DateTime.now());

  PartidaJogador colocarNaListaEspera(int ordem) {
    return copyWith(statusPresenca: StatusPresencaEnum.listaEspera, ordemListaEspera: ordem, updatedAt: DateTime.now());
  }

  PartidaJogador cancelar() => copyWith(statusPresenca: StatusPresencaEnum.cancelado, updatedAt: DateTime.now());

  PartidaJogador copyWith({
    String? id,
    String? partidaId,
    String? usuarioId,
    StatusPresencaEnum? statusPresenca,
    OrigemJogadorPartidaEnum? origem,
    int? ordemListaEspera,
    DateTime? confirmadoEm,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PartidaJogador(
      id: id ?? this.id,
      partidaId: partidaId ?? this.partidaId,
      usuarioId: usuarioId ?? this.usuarioId,
      statusPresenca: statusPresenca ?? this.statusPresenca,
      origem: origem ?? this.origem,
      ordemListaEspera: ordemListaEspera ?? this.ordemListaEspera,
      confirmadoEm: confirmadoEm ?? this.confirmadoEm,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, partidaId, usuarioId, statusPresenca, origem, ordemListaEspera, confirmadoEm, createdAt, updatedAt];
}
