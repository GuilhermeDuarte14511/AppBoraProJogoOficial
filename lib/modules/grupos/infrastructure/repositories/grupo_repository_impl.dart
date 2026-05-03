import '../../domain/entities/grupo.dart';
import '../../domain/repositories/grupo_repository.dart';
import '../datasources/grupo_data_source.dart';

class GrupoRepositoryImpl implements GrupoRepository {
  const GrupoRepositoryImpl(this._dataSource);

  final IGrupoDataSource _dataSource;

  @override
  Future<Grupo?> getById(String grupoId) async {
    final model = await _dataSource.buscarGrupoPorId(grupoId);
    return model?.toEntity();
  }

  @override
  Future<List<Grupo>> listUserGroups(String usuarioId) async {
    final models = await _dataSource.listarGruposDoUsuario(usuarioId);
    return models.map((model) => model.toEntity()).toList();
  }
}
