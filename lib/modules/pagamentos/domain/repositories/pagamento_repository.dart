abstract class PagamentoRepository {
  Future<dynamic> save(dynamic pagamento);
  Future<void> createCashMovementForPayment(String pagamentoId);
}
