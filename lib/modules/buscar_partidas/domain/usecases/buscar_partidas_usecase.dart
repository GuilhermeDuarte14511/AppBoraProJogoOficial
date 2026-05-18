import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failure.dart';
import '../entities/filtro_busca_partidas.dart';
import '../repositories/buscar_partidas_repository.dart';

class BuscarPartidasUseCase {
  final BuscarPartidasRepository repository;
  BuscarPartidasUseCase(this.repository);

  Future<Either<Failure, BuscaPartidasResultado>> call(FiltroBuscaPartidas filtro) {
    return repository.buscarPartidas(filtro);
  }
}