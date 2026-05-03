import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/app/mock/mock_bora_jogo_database.dart';
import 'package:bora_jogo/core/enums/posicao_jogador_enum.dart';

void main() {
  test('seed inicial contém grupo, partida e jogadores pedidos no briefing', () {
    final database = MockBoraJogoDatabase.seed();

    expect(database.grupos.single.nome, 'Pelada Quarta 21h');
    expect(database.grupos.single.localPadrao, 'Arena Soccer Club');
    expect(database.grupos.single.valorMensal.value, 120);
    expect(database.grupos.single.valorAvulso.value, 30);
    expect(database.partidas.single.titulo, 'Pelada Quarta 21h');
    expect(database.usuarios.map((user) => user.apelido), containsAll(['J10', 'Lukinha', 'Paredão']));
    expect(database.usuarios.firstWhere((user) => user.apelido == 'Paredão').posicaoPrincipal, PosicaoJogadorEnum.goleiro);
  });
}
