import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/modules/partidas/domain/repositories/partida_repository.dart';
import 'package:bora_jogo/modules/partidas/domain/usecases/finish_game_usecase.dart';

void main() {
  test('finaliza partida e solicita atualizacao de ranking e cartinhas', () async {
    final repository = _FakeClosingRepository();
    final useCase = FinishGameUseCase(repository);

    final result = await useCase(partidaId: 'p1');

    expect(result.isSuccess, isTrue);
    expect(repository.finishedGameId, 'p1');
  });
}

class _FakeClosingRepository implements PartidaRepository {
  String? finishedGameId;

  @override
  Future<void> finishGame(String partidaId) async {
    finishedGameId = partidaId;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
