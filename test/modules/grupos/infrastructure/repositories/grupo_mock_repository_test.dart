import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/app/mock/mock_bora_jogo_database.dart';
import 'package:bora_jogo/modules/grupos/infrastructure/repositories/grupo_mock_repository.dart';

void main() {
  test('lista apenas grupos ativos do usuário informado', () async {
    final repository = GrupoMockRepository(MockBoraJogoDatabase.seed());

    final grupos = await repository.listUserGroups('joao');

    expect(grupos, hasLength(1));
    expect(grupos.single.nome, 'Pelada Quarta 21h');
  });
}
