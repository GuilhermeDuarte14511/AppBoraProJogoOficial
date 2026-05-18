import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/filtro_busca_partidas.dart';
import '../../domain/entities/partida_publica.dart';
import '../../domain/repositories/buscar_partidas_repository.dart';
import '../datasources/buscar_partidas_datasource.dart';
import '../datasources/buscar_partidas_local_datasource.dart';

class BuscarPartidasRepositoryImpl implements BuscarPartidasRepository {
  final BuscarPartidasDataSource remoteDataSource;
  final BuscarPartidasLocalDataSource localDataSource;

  BuscarPartidasRepositoryImpl(this.remoteDataSource, this.localDataSource);

  @override
  Future<Either<Failure, BuscaPartidasResultado>> buscarPartidas(FiltroBuscaPartidas filtro) async {
    try {
      final models = await remoteDataSource.buscarPartidas(filtro);
      await localDataSource.cachePartidas(models);
      
      final partidas = models.map((m) => m.toEntity()).toList();
      
      return Right(BuscaPartidasResultado(
        partidas: partidas,
        filtroAplicado: filtro,
        totalEncontrado: partidas.length,
        searchedAt: DateTime.now(),
      ));
    } catch (e) {
      try {
        final localModels = await localDataSource.getCachedPartidas(filtro);
        if (localModels.isNotEmpty) {
           final partidas = localModels.map((m) => m.toEntity()).toList();
           return Right(BuscaPartidasResultado(
            partidas: partidas,
            filtroAplicado: filtro,
            totalEncontrado: partidas.length,
            searchedAt: DateTime.now(), // Poderíamos adicionar flag isOffline no domínio
          ));
        }
        return Left(Failure(message: 'Erro de rede e sem cache disponível.'));
      } catch (cacheError) {
        return Left(Failure(message: 'Erro ao buscar partidas e falha ao ler cache.'));
      }
    }
  }

  @override
  Future<Either<Failure, List<PartidaPublica>>> listarPartidasProximas({required double distanciaMaximaKm}) async {
    try {
      final models = await remoteDataSource.listarPartidasProximas(distanciaMaximaKm: distanciaMaximaKm);
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(Failure(message: 'Erro ao listar partidas: $e'));
    }
  }

  @override
  Future<Either<Failure, PartidaPublica?>> buscarPartidaPorId(String partidaId) async {
    try {
      final model = await remoteDataSource.buscarPartidaPorId(partidaId);
      return Right(model?.toEntity());
    } catch (e) {
      return Left(Failure(message: 'Erro ao buscar partida por ID: $e'));
    }
  }
}