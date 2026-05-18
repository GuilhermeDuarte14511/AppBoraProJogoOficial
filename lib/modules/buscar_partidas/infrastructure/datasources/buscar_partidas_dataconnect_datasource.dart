import "../../domain/entities/filtro_busca_partidas.dart";
import "../models/models.dart";
import "../../../../core/data_connect/generated/bora.dart";
import "buscar_partidas_datasource.dart";

class BuscarPartidasDataConnectDataSource implements BuscarPartidasDataSource {
  final BoraConnector _bora = BoraConnector.instance;

  @override
  Future<List<PartidaPublicaModel>> buscarPartidas(FiltroBuscaPartidas filtro) async {
    final result = await _bora.buscarPartidasPublicas().limit(50).execute();
    return _parseResult(result.data.partidasPublicas);
  }

  @override
  Future<List<PartidaPublicaModel>> listarPartidasProximas({required double distanciaMaximaKm, int limit = 20}) async {
    final result = await _bora.buscarPartidasPublicas().limit(limit).execute();
    return _parseResult(result.data.partidasPublicas);
  }

  @override
  Future<PartidaPublicaModel?> buscarPartidaPorId(String partidaId) async {
    return null; // A implementar
  }

  List<PartidaPublicaModel> _parseResult(List<BuscarPartidasPublicasPartidasPublicas> partidas) {
    return partidas.map((p) => PartidaPublicaModel.fromJson({
      "id": p.id,
      "titulo": p.titulo,
      "descricao": p.descricao,
      "tipoPartida": p.tipoPartida,
      "tipoPiso": p.tipoPiso,
      "periodo": p.periodo,
      "nivelTecnico": p.nivelTecnico,
      "local": null,
      "dataHoraInicio": p.dataHoraInicio.toDateTime().toIso8601String(),
      "dataHoraFim": p.dataHoraFim?.toDateTime().toIso8601String(),
      "vagasTotais": p.vagasTotais,
      "vagasOcupadas": p.vagasOcupadas,
      "valorPorJogador": p.valorPorJogador,
      "distanciaKmMock": p.distanciaKmMock,
      "avaliacao": p.avaliacao,
      "destaque": p.destaque,
      "patrocinada": p.patrocinada,
      "permiteEntradaDireta": p.permiteEntradaDireta,
      "status": p.status,
      "badges": [],
      "createdAt": p.createdAt.toDateTime().toIso8601String(),
    })).toList();
  }
}
