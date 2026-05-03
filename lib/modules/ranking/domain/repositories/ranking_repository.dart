import '../entities/ranking_entry.dart';

abstract class RankingRepository {
  Future<List<RankingEntry>> getGroupRanking(String grupoId);
}
