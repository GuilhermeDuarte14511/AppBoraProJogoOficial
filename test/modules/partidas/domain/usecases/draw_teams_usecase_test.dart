import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/core/enums/nivel_carta_enum.dart';
import 'package:bora_jogo/core/enums/pe_dominante_enum.dart';
import 'package:bora_jogo/core/enums/posicao_jogador_enum.dart';
import 'package:bora_jogo/modules/partidas/domain/usecases/draw_teams_usecase.dart';
import 'package:bora_jogo/modules/usuarios/domain/entities/usuario.dart';

void main() {
  test('distribui jogadores equilibrando overall e separando goleiros quando possivel', () {
    final players = [
      _player('g1', 'Pedro', PosicaoJogadorEnum.goleiro, 84),
      _player('g2', 'Rafael', PosicaoJogadorEnum.goleiro, 79),
      _player('j1', 'Joao', PosicaoJogadorEnum.atacante, 82),
      _player('j2', 'Lucas', PosicaoJogadorEnum.meia, 78),
      _player('j3', 'Bruno', PosicaoJogadorEnum.ponta, 80),
      _player('j4', 'Diego', PosicaoJogadorEnum.volante, 75),
    ];

    final result = DrawTeamsUseCase().call(players: players, numberOfTeams: 2);

    expect(result.isSuccess, isTrue);
    final teams = result.valueOrNull!;
    expect(teams, hasLength(2));
    expect(teams.every((team) => team.jogadores.length == 3), isTrue);
    expect(teams.every((team) => team.jogadores.any((p) => p.posicaoPrincipal == PosicaoJogadorEnum.goleiro)), isTrue);
    final firstAverage = teams.first.mediaOverall?.value ?? 0;
    final lastAverage = teams.last.mediaOverall?.value ?? 0;
    expect((firstAverage - lastAverage).abs() <= 4, isTrue);
  });
}

Usuario _player(String id, String nome, PosicaoJogadorEnum posicao, int overall) {
  return Usuario(
    id: id,
    authId: id,
    nome: nome,
    apelido: nome,
    email: '$id@teste.com',
    telefone: null,
    fotoUrl: null,
    cidade: 'São Paulo',
    posicaoPrincipal: posicao,
    posicoesSecundarias: const [],
    peDominante: PeDominanteEnum.direito,
    nivelTecnicoInicial: overall,
    numeroCamisa: null,
    ativo: true,
    createdAt: DateTime(2026, 1, 1),
    updatedAt: DateTime(2026, 1, 1),
    overall: overall,
    nivelCarta: NivelCartaEnum.ouro,
  );
}
