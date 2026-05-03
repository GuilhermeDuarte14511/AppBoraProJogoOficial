import 'package:equatable/equatable.dart';

import '../../../../core/enums/status_pagamento_enum.dart';
import '../../../../core/value_objects/money.dart';

class Mensalidade extends Equatable {
  Mensalidade({
    required this.id,
    required this.grupoId,
    required this.usuarioId,
    required this.competencia,
    required Object valor,
    required this.vencimento,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  }) : valor = _money(valor);

  final String id;
  final String grupoId;
  final String usuarioId;
  final String competencia;
  final Money valor;
  final DateTime vencimento;
  final StatusPagamentoEnum status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get vencida => pendente && DateTime.now().isAfter(vencimento);
  bool get paga => status == StatusPagamentoEnum.pago;
  bool get pendente => status == StatusPagamentoEnum.pendente;

  Mensalidade marcarComoPaga() => copyWith(status: StatusPagamentoEnum.pago, updatedAt: DateTime.now());

  Mensalidade marcarComoIsenta() => copyWith(status: StatusPagamentoEnum.isento, updatedAt: DateTime.now());

  Mensalidade cancelar() => copyWith(status: StatusPagamentoEnum.cancelado, updatedAt: DateTime.now());

  Mensalidade copyWith({
    String? id,
    String? grupoId,
    String? usuarioId,
    String? competencia,
    Object? valor,
    DateTime? vencimento,
    StatusPagamentoEnum? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Mensalidade(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      usuarioId: usuarioId ?? this.usuarioId,
      competencia: competencia ?? this.competencia,
      valor: valor ?? this.valor,
      vencimento: vencimento ?? this.vencimento,
      status: status ?? this.status,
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
  List<Object?> get props => [id, grupoId, usuarioId, competencia, valor, vencimento, status, createdAt, updatedAt];
}
