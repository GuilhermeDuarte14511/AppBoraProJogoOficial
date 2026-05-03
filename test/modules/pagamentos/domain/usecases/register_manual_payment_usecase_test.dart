import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/core/enums/metodo_pagamento_enum.dart';
import 'package:bora_jogo/modules/pagamentos/domain/repositories/pagamento_repository.dart';
import 'package:bora_jogo/modules/pagamentos/domain/usecases/register_manual_payment_usecase.dart';

void main() {
  test('registra pagamento manual pago e cria entrada no caixa', () async {
    final repository = _FakePagamentoRepository();
    final useCase = RegisterManualPaymentUseCase(repository);

    final result = await useCase(
      grupoId: 'g1',
      usuarioId: 'u1',
      valor: 120,
      metodoPagamento: MetodoPagamentoEnum.pixManual,
      registradoPor: 'admin',
      competencia: '2026-04',
      marcarComoPago: true,
    );

    expect(result.isSuccess, isTrue);
    expect(result.valueOrNull?.valor.value, 120);
    expect(repository.cashMovementCreated, isTrue);
  });
}

class _FakePagamentoRepository implements PagamentoRepository {
  bool cashMovementCreated = false;

  @override
  Future<void> createCashMovementForPayment(String pagamentoId) async {
    cashMovementCreated = true;
  }

  @override
  Future<dynamic> save(dynamic pagamento) async => pagamento;
}
