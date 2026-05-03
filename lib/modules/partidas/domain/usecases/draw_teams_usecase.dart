import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../../usuarios/domain/entities/usuario.dart';
import '../entities/time_partida.dart';

class DrawTeamsUseCase {
  Result<List<TimePartida>> call({
    required List<Usuario> players,
    required int numberOfTeams,
  }) {
    if (numberOfTeams < 2 || players.length < numberOfTeams) {
      return const Error(Failure(message: 'Quantidade de times inválida'));
    }

    final buckets = List.generate(numberOfTeams, (_) => <Usuario>[]);
    final goalkeepers = players.where((player) => player.posicaoPrincipal == PosicaoJogadorEnum.goleiro).toList()
      ..sort((a, b) => b.overall.compareTo(a.overall));
    final fieldPlayers = players.where((player) => player.posicaoPrincipal != PosicaoJogadorEnum.goleiro).toList()
      ..sort((a, b) => b.overall.compareTo(a.overall));

    for (var index = 0; index < goalkeepers.length; index++) {
      buckets[index % numberOfTeams].add(goalkeepers[index]);
    }

    for (final player in fieldPlayers) {
      buckets.sort((a, b) => _teamTotal(a).compareTo(_teamTotal(b)));
      buckets.first.add(player);
    }

    final colors = ['#EF4444', '#571BC1', '#EEC200', '#1E6BFF'];
    final teams = buckets.asMap().entries.map((entry) {
      final index = entry.key;
      final jogadores = entry.value;
      return TimePartida(
        id: 'time-${index + 1}',
        partidaId: 'partida-hoje',
        nome: 'Time ${String.fromCharCode(65 + index)}',
        cor: colors[index % colors.length],
        mediaOverall: _teamAverage(jogadores),
        createdAt: DateTime.now(),
        jogadores: List.unmodifiable(jogadores),
      );
    }).toList();

    return Success(teams);
  }

  static int _teamTotal(List<Usuario> players) {
    return players.fold(0, (total, player) => total + player.overall);
  }

  static double _teamAverage(List<Usuario> players) {
    if (players.isEmpty) return 0;
    return _teamTotal(players) / players.length;
  }
}
