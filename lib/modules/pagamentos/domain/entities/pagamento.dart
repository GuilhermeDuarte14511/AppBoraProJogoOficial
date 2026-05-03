import 'package:equatable/equatable.dart';

import '../../../../core/enums/metodo_pagamento_enum.dart';
import '../../../../core/enums/status_pagamento_enum.dart';
import '../../../../core/value_objects/money.dart';

class Pagamento extends Equatable {
  Pagamento({
    required this.id,
    required this.grupoId,
    required this.usuarioId,
    this.partidaId,
    this.mensalidadeId,
    this.competencia,
    required Object valor,
    required this.metodoPagamento,
    required this.status,
    this.pagoEm,
    this.registradoPor,
    this.observacao,
    required this.createdAt,
    this.updatedAt,
  }) : valor = _money(valor);

  final String id;
  final String grupoId;
  final String usuarioId;
  final String? partidaId;
  final String? mensalidadeId;
  final String? competencia;
  final Money valor;
  final MetodoPagamentoEnum metodoPagamento;
  final StatusPagamentoEnum status;
  final DateTime? pagoEm;
  final String? registradoPor;
  final String? observacao;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get pago => status == StatusPagamentoEnum.pago;
  bool get pendente => status == StatusPagamentoEnum.pendente;
  bool get atrasado => status == StatusPagamentoEnum.atrasado;

  Pagamento marcarComoPago(String adminId, MetodoPagamentoEnum metodo, DateTime pagoEm) {
    return copyWith(
      metodoPagamento: metodo,
      status: StatusPagamentoEnum.pago,
      pagoEm: pagoEm,
      registradoPor: adminId,
      updatedAt: DateTime.now(),
    );
  }

  Pagamento marcarComoIsento(String adminId) {
    return copyWith(
      metodoPagamento: MetodoPagamentoEnum.isencao,
      status: StatusPagamentoEnum.isento,
      registradoPor: adminId,
      updatedAt: DateTime.now(),
    );
  }

  Pagamento cancelar() => copyWith(status: StatusPagamentoEnum.cancelado, updatedAt: DateTime.now());

  Pagamento copyWith({
    String? id,
    String? grupoId,
    String? usuarioId,
    String? partidaId,
    String? mensalidadeId,
    String? competencia,
    Object? valor,
    MetodoPagamentoEnum? metodoPagamento,
    StatusPagamentoEnum? status,
    DateTime? pagoEm,
    String? registradoPor,
    String? observacao,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Pagamento(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      usuarioId: usuarioId ?? this.usuarioId,
      partidaId: partidaId ?? this.partidaId,
      mensalidadeId: mensalidadeId ?? this.mensalidadeId,
      competencia: competencia ?? this.competencia,
      valor: valor ?? this.valor,
      metodoPagamento: metodoPagamento ?? this.metodoPagamento,
      status: status ?? this.status,
      pagoEm: pagoEm ?? this.pagoEm,
      registradoPor: registradoPor ?? this.registradoPor,
      observacao: observacao ?? this.observacao,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static Money _money(Object value) {
    if (value is Money) return value;
    if (value is num) return Money(value.toDouble());
    throw ArgumentError.value(value, 'valor', 'valor must be Money or num.');
  }

  @override
  List<Object?> get props => [
        id,
        grupoId,
        usuarioId,
        partidaId,
        mensalidadeId,
        competencia,
        valor,
        metodoPagamento,
        status,
        pagoEm,
        registradoPor,
        observacao,
        createdAt,
        updatedAt,
      ];
}
