import '../../../../app/mock/mock_bora_jogo_database.dart';
import '../../domain/entities/grupo.dart';
import '../../domain/repositories/grupo_repository.dart';

class GrupoMockRepository implements GrupoRepository {
  const GrupoMockRepository(this._database);

  final MockBoraJogoDatabase _database;

  @override
  Future<Grupo?> getById(String grupoId) async {
    return _database.grupos.where((grupo) => grupo.id == grupoId).firstOrNull;
  }

  @override
  Future<List<Grupo>> listUserGroups(String usuarioId) async {
    final memberGroupIds = _database.membros
        .where((membro) => membro.usuarioId == usuarioId)
        .map((membro) => membro.grupoId)
        .toSet();
    return _database.grupos.where((grupo) => grupo.ativo && memberGroupIds.contains(grupo.id)).toList();
  }
}
