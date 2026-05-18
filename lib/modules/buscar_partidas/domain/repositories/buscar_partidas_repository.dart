import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failure.dart';
import '../entities/filtro_busca_partidas.dart';
import '../entities/partida_publica.dart';

abstract class BuscarPartidasRepository {
  Future<Either<Failure, BuscaPartidasResultado>> buscarPartidas(FiltroBuscaPartidas filtro);
  Future<Either<Failure, List<PartidaPublica>>> listarPartidasProximas({required double distanciaMaximaKm});
  Future<Either<Failure, PartidaPublica?>> buscarPartidaPorId(String partidaId);
}