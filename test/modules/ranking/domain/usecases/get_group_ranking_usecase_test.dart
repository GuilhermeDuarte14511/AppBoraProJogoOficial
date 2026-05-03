import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/app/mock/mock_bora_jogo_database.dart';
import 'package:bora_jogo/modules/ranking/infrastructure/repositories/ranking_mock_repository.dart';
import 'package:bora_jogo/modules/ranking/domain/usecases/get_group_ranking_usecase.dart';

void main() {
  test('ordena ranking por pontos e overall para desempate', () async {
    final repository = RankingMockRepository(MockBoraJogoDatabase.seed());
    final useCase = GetGroupRankingUseCase(repository);

    final result = await useCase('grupo-pelada-quarta');

    expect(result.isSuccess, isTrue);
    expect(result.valueOrNull!.first.apelido, 'J10');
    expect(result.valueOrNull!.first.pontos, greaterThan(0));
  });
}
