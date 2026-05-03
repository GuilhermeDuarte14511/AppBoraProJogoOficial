import 'package:equatable/equatable.dart';

import '../../../../core/enums/tipo_movimentacao_caixa_enum.dart';
import '../../../../core/value_objects/money.dart';

class CaixaMovimentacao extends Equatable {
  CaixaMovimentacao({
    required this.id,
    required this.grupoId,
    required this.tipo,
    required this.descricao,
    required Object valor,
    required this.dataMovimento,
    required this.criadoPor,
    required this.createdAt,
  }) : valor = _money(valor);

  final String id;
  final String grupoId;
  final TipoMovimentacaoCaixaEnum tipo;
  final String descricao;
  final Money valor;
  final DateTime dataMovimento;
  final String criadoPor;
  final DateTime createdAt;

  bool get isEntrada => tipo == TipoMovimentacaoCaixaEnum.entrada;
  bool get isSaida => tipo == TipoMovimentacaoCaixaEnum.saida;
  bool get isAjuste => tipo == TipoMovimentacaoCaixaEnum.ajuste;

  CaixaMovimentacao copyWith({
    String? id,
    String? grupoId,
    TipoMovimentacaoCaixaEnum? tipo,
    String? descricao,
    Object? valor,
    DateTime? dataMovimento,
    String? criadoPor,
    DateTime? createdAt,
  }) {
    return CaixaMovimentacao(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      tipo: tipo ?? this.tipo,
      descricao: descricao ?? this.descricao,
      valor: valor ?? this.valor,
      dataMovimento: dataMovimento ?? this.dataMovimento,
      criadoPor: criadoPor ?? this.criadoPor,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static Money _money(Object value) {
    if (value is Money) return value;
    if (value is num) return Money(value.toDouble());
    throw ArgumentError.value(value, 'valor', 'valor must be Money or num.');
  }

  @override
  List<Object?> get props => [id, grupoId, tipo, descricao, valor, dataMovimento, criadoPor, createdAt];
}
