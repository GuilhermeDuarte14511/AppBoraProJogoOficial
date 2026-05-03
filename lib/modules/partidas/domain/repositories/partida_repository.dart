import '../entities/partida.dart';
import '../entities/partida_jogador.dart';

abstract class PartidaRepository {
  Future<Partida?> getById(String id);
  Future<List<PartidaJogador>> listPlayers(String partidaId);
  Future<PartidaJogador> savePlayer(PartidaJogador jogador);
  Future<void> saveClosingDraft(String partidaId);
  Future<void> finishGame(String partidaId);
}
