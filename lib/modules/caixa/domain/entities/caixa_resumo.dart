import 'package:equatable/equatable.dart';

import '../../../../core/value_objects/money.dart';

class CaixaResumo extends Equatable {
  CaixaResumo({
    required this.grupoId,
    required Object totalEntradas,
    required Object totalSaidas,
    required Object saldo,
    required Object totalPendente,
    required this.competenciaInicio,
    required this.competenciaFim,
  })  : totalEntradas = _money(totalEntradas),
        totalSaidas = _money(totalSaidas),
        saldo = _money(saldo),
        totalPendente = _money(totalPendente);

  final String grupoId;
  final Money totalEntradas;
  final Money totalSaidas;
  final Money saldo;
  final Money totalPendente;
  final DateTime competenciaInicio;
  final DateTime competenciaFim;

  bool get saldoPositivo => saldo.isPositive;
  bool get saldoZerado => saldo.isZero;

  CaixaResumo copyWith({
    String? grupoId,
    Object? totalEntradas,
    Object? totalSaidas,
    Object? saldo,
    Object? totalPendente,
    DateTime? competenciaInicio,
    DateTime? competenciaFim,
  }) {
    return CaixaResumo(
      grupoId: grupoId ?? this.grupoId,
      totalEntradas: totalEntradas ?? this.totalEntradas,
      totalSaidas: totalSaidas ?? this.totalSaidas,
      saldo: saldo ?? this.saldo,
      totalPendente: totalPendente ?? this.totalPendente,
      competenciaInicio: competenciaInicio ?? this.competenciaInicio,
      competenciaFim: competenciaFim ?? this.competenciaFim,
    );
  }

  static Money _money(Object value) {
    if (value is Money) return value;
    if (value is num) return Money(value.toDouble());
    throw ArgumentError.value(value, 'money', 'Value must be Money or num.');
  }

  @override
  List<Object?> get props => [grupoId, totalEntradas, totalSaidas, saldo, totalPendente, competenciaInicio, competenciaFim];
}
