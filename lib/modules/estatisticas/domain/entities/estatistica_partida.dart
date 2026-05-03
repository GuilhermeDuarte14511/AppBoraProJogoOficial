import 'package:equatable/equatable.dart';

class EstatisticaPartida extends Equatable {
  EstatisticaPartida({
    required this.id,
    required this.partidaId,
    required this.usuarioId,
    this.timePartidaId,
    required this.gols,
    required this.assistencias,
    required this.venceu,
    this.nota,
    required this.cartaoAmarelo,
    required this.cartaoVermelho,
    required this.melhorDaPartida,
    required this.destaqueOfensivo,
    required this.destaqueDefensivo,
    this.observacao,
    required this.createdAt,
  }) {
    _validateNonNegative(gols, 'gols');
    _validateNonNegative(assistencias, 'assistencias');
    _validateNota(nota);
  }

  final String id;
  final String partidaId;
  final String usuarioId;
  final String? timePartidaId;
  final int gols;
  final int assistencias;
  final bool venceu;
  final double? nota;
  final bool cartaoAmarelo;
  final bool cartaoVermelho;
  final bool melhorDaPartida;
  final bool destaqueOfensivo;
  final bool destaqueDefensivo;
  final String? observacao;
  final DateTime createdAt;

  bool get possuiParticipacaoEmGol => gols > 0 || assistencias > 0;
  bool get recebeuCartao => cartaoAmarelo || cartaoVermelho;

  EstatisticaPartida adicionarGol() => copyWith(gols: gols + 1);

  EstatisticaPartida removerGol() => copyWith(gols: gols > 0 ? gols - 1 : 0);

  EstatisticaPartida adicionarAssistencia() => copyWith(assistencias: assistencias + 1);

  EstatisticaPartida removerAssistencia() => copyWith(assistencias: assistencias > 0 ? assistencias - 1 : 0);

  EstatisticaPartida definirNota(double nota) => copyWith(nota: nota);

  EstatisticaPartida marcarMelhorDaPartida() => copyWith(melhorDaPartida: true);

  EstatisticaPartida copyWith({
    String? id,
    String? partidaId,
    String? usuarioId,
    String? timePartidaId,
    int? gols,
    int? assistencias,
    bool? venceu,
    double? nota,
    bool? cartaoAmarelo,
    bool? cartaoVermelho,
    bool? melhorDaPartida,
    bool? destaqueOfensivo,
    bool? destaqueDefensivo,
    String? observacao,
    DateTime? createdAt,
  }) {
    return EstatisticaPartida(
      id: id ?? this.id,
      partidaId: partidaId ?? this.partidaId,
      usuarioId: usuarioId ?? this.usuarioId,
      timePartidaId: timePartidaId ?? this.timePartidaId,
      gols: gols ?? this.gols,
      assistencias: assistencias ?? this.assistencias,
      venceu: venceu ?? this.venceu,
      nota: nota ?? this.nota,
      cartaoAmarelo: cartaoAmarelo ?? this.cartaoAmarelo,
      cartaoVermelho: cartaoVermelho ?? this.cartaoVermelho,
      melhorDaPartida: melhorDaPartida ?? this.melhorDaPartida,
      destaqueOfensivo: destaqueOfensivo ?? this.destaqueOfensivo,
      destaqueDefensivo: destaqueDefensivo ?? this.destaqueDefensivo,
      observacao: observacao ?? this.observacao,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static void _validateNonNegative(int value, String field) {
    if (value < 0) throw ArgumentError.value(value, field, '$field cannot be negative.');
  }

  static void _validateNota(double? value) {
    if (value != null && (value < 0 || value > 10)) {
      throw ArgumentError.value(value, 'nota', 'nota must be between 0 and 10.');
    }
  }

  @override
  List<Object?> get props => [
        id,
        partidaId,
        usuarioId,
        timePartidaId,
        gols,
        assistencias,
        venceu,
        nota,
        cartaoAmarelo,
        cartaoVermelho,
        melhorDaPartida,
        destaqueOfensivo,
        destaqueDefensivo,
        observacao,
        createdAt,
      ];
}
