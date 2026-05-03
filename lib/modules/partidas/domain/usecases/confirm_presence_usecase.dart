import '../../../../core/enums/origem_jogador_partida_enum.dart';
import '../../../../core/enums/status_membro_enum.dart';
import '../../../../core/enums/status_presenca_enum.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../entities/partida_jogador.dart';
import '../repositories/partida_repository.dart';

class ConfirmPresenceUseCase {
  const ConfirmPresenceUseCase(this._repository);

  final PartidaRepository _repository;

  Future<Result<PartidaJogador>> call({
    required String partidaId,
    required String usuarioId,
    required StatusMembroEnum statusMembro,
    required OrigemJogadorPartidaEnum origem,
  }) async {
    if (statusMembro == StatusMembroEnum.bloqueado || statusMembro == StatusMembroEnum.inadimplente) {
      return const Error(Failure(message: 'Jogador impedido de confirmar presença'));
    }

    final partida = await _repository.getById(partidaId);
    if (partida == null) {
      return const Error(Failure(message: 'Partida não encontrada'));
    }

    final jogadores = await _repository.listPlayers(partidaId);
    final confirmed = jogadores.where((jogador) => jogador.statusPresenca == StatusPresencaEnum.confirmado).length;
    final waiting = jogadores.where((jogador) => jogador.statusPresenca == StatusPresencaEnum.listaEspera).length;
    final hasVacancy = confirmed < partida.limiteJogadores;
    final now = DateTime.now();

    final jogador = PartidaJogador(
      id: 'pj-$partidaId-$usuarioId',
      partidaId: partidaId,
      usuarioId: usuarioId,
      statusPresenca: hasVacancy ? StatusPresencaEnum.confirmado : StatusPresencaEnum.listaEspera,
      origem: origem,
      ordemListaEspera: hasVacancy ? null : waiting + 1,
      confirmadoEm: hasVacancy ? now : null,
      createdAt: now,
      updatedAt: now,
    );

    return Success(await _repository.savePlayer(jogador));
  }
}
