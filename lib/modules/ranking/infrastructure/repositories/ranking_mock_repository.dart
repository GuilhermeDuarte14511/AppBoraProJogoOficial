import '../../../../app/mock/mock_bora_jogo_database.dart';
import '../../domain/entities/ranking_entry.dart';
import '../../domain/repositories/ranking_repository.dart';

class RankingMockRepository implements RankingRepository {
  const RankingMockRepository(this._database);

  final MockBoraJogoDatabase _database;

  @override
  Future<List<RankingEntry>> getGroupRanking(String grupoId) async {
    final members = _database.membros.where((membro) => membro.grupoId == grupoId).map((membro) => membro.usuarioId).toSet();
    final ordered = _database.usuarios.where((usuario) => members.contains(usuario.id)).toList()
      ..sort((a, b) {
        final pointsCompare = _pointsFor(b.id, b.overall).compareTo(_pointsFor(a.id, a.overall));
        if (pointsCompare != 0) return pointsCompare;
        return b.overall.compareTo(a.overall);
      });

    return ordered.asMap().entries.map((entry) {
      final index = entry.key;
      final usuario = entry.value;
      return RankingEntry(
        usuario: usuario,
        posicao: index + 1,
        pontos: _pointsFor(usuario.id, usuario.overall),
        gols: _goalsFor(usuario.id),
        assistencias: _assistsFor(usuario.id),
        jogos: 8 + (index % 4),
      );
    }).toList();
  }

  int _pointsFor(String userId, int overall) {
    return switch (userId) {
      'joao' => 126,
      'bruno' => 118,
      'marcos' => 116,
      'pedro' => 110,
      _ => overall + 20,
    };
  }

  int _goalsFor(String userId) {
    return switch (userId) {
      'joao' => 18,
      'bruno' => 14,
      'marcos' => 16,
      _ => 4,
    };
  }

  int _assistsFor(String userId) {
    return switch (userId) {
      'lucas' => 12,
      'joao' => 9,
      'bruno' => 8,
      _ => 3,
    };
  }
}
