import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../infrastructure/datasources/buscar_partidas_local_datasource.dart';
import '../../infrastructure/datasources/buscar_partidas_dataconnect_datasource.dart';
import '../../infrastructure/datasources/buscar_partidas_datasource.dart';
import '../../infrastructure/repositories/buscar_partidas_repository_impl.dart';
import '../../domain/repositories/buscar_partidas_repository.dart';
import '../../domain/usecases/buscar_partidas_usecase.dart';

export 'buscar_partidas_controller.dart';
export 'buscar_partidas_state.dart';

part 'buscar_partidas_providers.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in main() with await SharedPreferences.getInstance()');
}

@Riverpod(keepAlive: true)
BuscarPartidasDataSource buscarPartidasDataSource(Ref ref) {
  return BuscarPartidasDataConnectDataSource();
}

@Riverpod(keepAlive: true)
BuscarPartidasLocalDataSource buscarPartidasLocalDataSource(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return BuscarPartidasLocalDataSource(prefs);
}

@Riverpod(keepAlive: true)
BuscarPartidasRepository buscarPartidasRepository(Ref ref) {
  final dataSource = ref.watch(buscarPartidasDataSourceProvider);
  final localDataSource = ref.watch(buscarPartidasLocalDataSourceProvider);
  return BuscarPartidasRepositoryImpl(dataSource, localDataSource);
}

@riverpod
BuscarPartidasUseCase buscarPartidasUseCase(Ref ref) {
  final repo = ref.watch(buscarPartidasRepositoryProvider);
  return BuscarPartidasUseCase(repo);
}