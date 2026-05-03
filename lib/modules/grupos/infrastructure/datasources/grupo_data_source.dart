import '../models/grupo_model.dart';

class CriarGrupoDto {
  const CriarGrupoDto({required this.nome, required this.criadoPor});

  final String nome;
  final String criadoPor;
}

class AtualizarGrupoDto {
  const AtualizarGrupoDto({required this.id, required this.nome});

  final String id;
  final String nome;
}

abstract class IGrupoDataSource {
  Future<List<GrupoModel>> listarGruposDoUsuario(String usuarioId);
  Future<GrupoModel> criarGrupo(CriarGrupoDto dto);
  Future<GrupoModel?> buscarGrupoPorId(String grupoId);
  Future<void> atualizarGrupo(AtualizarGrupoDto dto);
}

class GrupoDataConnectDataSource implements IGrupoDataSource {
  @override
  Future<List<GrupoModel>> listarGruposDoUsuario(String usuarioId) {
    throw UnimplementedError('Conectar às queries geradas pelo Firebase Data Connect.');
  }

  @override
  Future<GrupoModel> criarGrupo(CriarGrupoDto dto) {
    throw UnimplementedError('Conectar à mutation criarGrupo do Firebase Data Connect.');
  }

  @override
  Future<GrupoModel?> buscarGrupoPorId(String grupoId) {
    throw UnimplementedError('Conectar à query buscarGrupoPorId do Firebase Data Connect.');
  }

  @override
  Future<void> atualizarGrupo(AtualizarGrupoDto dto) {
    throw UnimplementedError('Conectar à mutation atualizarGrupo do Firebase Data Connect.');
  }
}
