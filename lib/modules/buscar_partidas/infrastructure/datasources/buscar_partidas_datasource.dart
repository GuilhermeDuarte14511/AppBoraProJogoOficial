import '../models/models.dart';
import '../../domain/entities/filtro_busca_partidas.dart';

abstract class BuscarPartidasDataSource {
  Future<List<PartidaPublicaModel>> buscarPartidas(FiltroBuscaPartidas filtro);
  Future<List<PartidaPublicaModel>> listarPartidasProximas({required double distanciaMaximaKm, int limit = 20});
  Future<PartidaPublicaModel?> buscarPartidaPorId(String partidaId);
}