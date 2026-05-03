import 'package:flutter_test/flutter_test.dart';
import 'package:bora_jogo/core/enums/origem_jogador_partida_enum.dart';
import 'package:bora_jogo/core/enums/status_membro_enum.dart';
import 'package:bora_jogo/core/enums/status_presenca_enum.dart';
import 'package:bora_jogo/modules/partidas/domain/entities/partida.dart';
import 'package:bora_jogo/modules/partidas/domain/entities/partida_jogador.dart';
import 'package:bora_jogo/modules/partidas/domain/repositories/partida_repository.dart';
import 'package:bora_jogo/modules/partidas/domain/usecases/confirm_presence_usecase.dart';

void main() {
  test('confirma jogador quando a partida ainda possui vagas', () async {
    final repository = _FakePartidaRepository(
      partida: Partida.fake(limiteJogadores: 2),
      jogadores: [
        PartidaJogador.fake(usuarioId: 'u1', statusPresenca: StatusPresencaEnum.confirmado),
      ],
    );
    final useCase = ConfirmPresenceUseCase(repository);

    final result = await useCase(
      partidaId: 'p1',
      usuarioId: 'u2',
      statusMembro: StatusMembroEnum.ativo,
      origem: OrigemJogadorPartidaEnum.mensalista,
    );

    expect(result.isSuccess, isTrue);
    expect(result.valueOrNull?.statusPresenca, StatusPresencaEnum.confirmado);
  });

  test('envia jogador para lista de espera quando a partida esta cheia', () async {
    final repository = _FakePartidaRepository(
      partida: Partida.fake(limiteJogadores: 1),
      jogadores: [
        PartidaJogador.fake(usuarioId: 'u1', statusPresenca: StatusPresencaEnum.confirmado),
      ],
    );
    final useCase = ConfirmPresenceUseCase(repository);

    final result = await useCase(
      partidaId: 'p1',
      usuarioId: 'u2',
      statusMembro: StatusMembroEnum.ativo,
      origem: OrigemJogadorPartidaEnum.avulso,
    );

    expect(result.isSuccess, isTrue);
    expect(result.valueOrNull?.statusPresenca, StatusPresencaEnum.listaEspera);
    expect(result.valueOrNull?.ordemListaEspera, 1);
  });
}

class _FakePartidaRepository implements PartidaRepository {
  _FakePartidaRepository({required this.partida, required this.jogadores});

  final Partida partida;
  final List<PartidaJogador> jogadores;

  @override
  Future<Partida?> getById(String id) async => partida;

  @override
  Future<List<PartidaJogador>> listPlayers(String partidaId) async => jogadores;

  @override
  Future<PartidaJogador> savePlayer(PartidaJogador jogador) async => jogador;

  @override
  Future<void> saveClosingDraft(String partidaId) async {}

  @override
  Future<void> finishGame(String partidaId) async {}
}
