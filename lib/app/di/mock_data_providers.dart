import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../modules/grupos/domain/repositories/grupo_repository.dart';
import '../../modules/grupos/domain/entities/grupo.dart';
import '../../modules/grupos/infrastructure/repositories/grupo_mock_repository.dart';
import '../../modules/partidas/domain/entities/partida.dart';
import '../../modules/partidas/domain/usecases/draw_teams_usecase.dart';
import '../../modules/ranking/domain/repositories/ranking_repository.dart';
import '../../modules/ranking/domain/entities/ranking_entry.dart';
import '../../modules/ranking/domain/usecases/get_group_ranking_usecase.dart';
import '../../modules/ranking/infrastructure/repositories/ranking_mock_repository.dart';
import '../../modules/usuarios/domain/entities/usuario.dart';
import '../mock/mock_bora_jogo_database.dart';

final mockDatabaseProvider = Provider<MockBoraJogoDatabase>((ref) {
  return MockBoraJogoDatabase.seed();
});

final grupoRepositoryProvider = Provider<GrupoRepository>((ref) {
  return GrupoMockRepository(ref.watch(mockDatabaseProvider));
});

final rankingRepositoryProvider = Provider<RankingRepository>((ref) {
  return RankingMockRepository(ref.watch(mockDatabaseProvider));
});

final getGroupRankingUseCaseProvider = Provider<GetGroupRankingUseCase>((ref) {
  return GetGroupRankingUseCase(ref.watch(rankingRepositoryProvider));
});

final mockPlayersProvider = Provider<List<Usuario>>((ref) {
  return ref.watch(mockDatabaseProvider).usuarios;
});

final mockGroupProvider = Provider<Grupo>((ref) {
  return ref.watch(mockDatabaseProvider).grupos.first;
});

final mockGameProvider = Provider<Partida>((ref) {
  return ref.watch(mockDatabaseProvider).partidas.first;
});

final mockTeamsProvider = Provider((ref) {
  final players = ref.watch(mockPlayersProvider);
  return DrawTeamsUseCase()
          .call(players: players, numberOfTeams: 2)
          .valueOrNull ??
      [];
});

final groupRankingProvider = FutureProvider<List<RankingEntry>>((ref) async {
  final useCase = ref.watch(getGroupRankingUseCaseProvider);
  return (await useCase('grupo-pelada-quarta')).valueOrNull ?? <RankingEntry>[];
});
