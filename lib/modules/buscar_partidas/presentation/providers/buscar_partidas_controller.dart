import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/usecases/buscar_partidas_usecase.dart';
import '../../domain/entities/filtro_busca_partidas.dart';
import 'buscar_partidas_providers.dart';

part 'buscar_partidas_controller.g.dart';

@riverpod
class BuscarPartidasController extends _$BuscarPartidasController {
  late final BuscarPartidasUseCase _useCase;

  @override
  BuscarPartidasState build() {
    _useCase = ref.watch(buscarPartidasUseCaseProvider);
    Future.microtask(() => loadInitial());
    return const BuscarPartidasState();
  }

  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await _useCase(state.filtro);
    
    result.fold(
      (failure) => state = state.copyWith(isLoading: false, errorMessage: failure.message),
      (data) => state = state.copyWith(
        isLoading: false,
        partidas: data.partidas,
        resultado: data,
      ),
    );
  }

  void updateSearchTerm(String value) {
    state = state.copyWith(filtro: state.filtro.atualizarTermo(value));
    search();
  }

  void updateDistance(double km) {
    state = state.copyWith(filtro: state.filtro.atualizarDistancia(km));
    search();
  }

  void openFilters() => state = state.copyWith(filtrosAberto: true);
  void closeFilters() => state = state.copyWith(filtrosAberto: false);

  void applyFilters(FiltroBuscaPartidas novoFiltro) {
    state = state.copyWith(filtro: novoFiltro, filtrosAberto: false);
    search();
  }

  void clearFilters() {
    state = state.copyWith(filtro: const FiltroBuscaPartidas());
    search();
  }

  Future<void> search() async {
    state = state.copyWith(isSearching: true, errorMessage: null);
    final result = await _useCase(state.filtro);
    
    result.fold(
      (failure) => state = state.copyWith(isSearching: false, errorMessage: failure.message),
      (data) => state = state.copyWith(
        isSearching: false,
        partidas: data.partidas,
        resultado: data,
        lastSearchAt: DateTime.now(),
      ),
    );
  }
}