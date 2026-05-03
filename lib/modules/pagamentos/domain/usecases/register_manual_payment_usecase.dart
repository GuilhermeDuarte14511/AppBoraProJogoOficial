import '../../../../core/enums/metodo_pagamento_enum.dart';
import '../../../../core/enums/status_pagamento_enum.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../entities/pagamento.dart';
import '../repositories/pagamento_repository.dart';

class RegisterManualPaymentUseCase {
  const RegisterManualPaymentUseCase(this._repository);

  final PagamentoRepository _repository;

  Future<Result<Pagamento>> call({
    required String grupoId,
    required String usuarioId,
    required double valor,
    required MetodoPagamentoEnum metodoPagamento,
    required String registradoPor,
    required String competencia,
    bool marcarComoPago = false,
    String? partidaId,
    String? observacao,
  }) async {
    if (valor < 0) {
      return const Error(Failure(message: 'Valor inválido'));
    }

    final now = DateTime.now();
    final pagamento = Pagamento(
      id: 'pag-${now.microsecondsSinceEpoch}',
      grupoId: grupoId,
      usuarioId: usuarioId,
      partidaId: partidaId,
      competencia: competencia,
      valor: valor,
      metodoPagamento: metodoPagamento,
      status: marcarComoPago ? StatusPagamentoEnum.pago : StatusPagamentoEnum.pendente,
      pagoEm: marcarComoPago ? now : null,
      registradoPor: registradoPor,
      observacao: observacao,
      createdAt: now,
      updatedAt: now,
    );

    final saved = await _repository.save(pagamento) as Pagamento;
    if (marcarComoPago && metodoPagamento != MetodoPagamentoEnum.isencao) {
      await _repository.createCashMovementForPayment(saved.id);
    }
    return Success(saved);
  }
}
