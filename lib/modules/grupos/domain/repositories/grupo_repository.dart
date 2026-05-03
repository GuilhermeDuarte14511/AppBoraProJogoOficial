import '../entities/grupo.dart';

abstract class GrupoRepository {
  Future<List<Grupo>> listUserGroups(String usuarioId);
  Future<Grupo?> getById(String grupoId);
}
