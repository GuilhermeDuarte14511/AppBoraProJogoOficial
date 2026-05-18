import '../../domain/entities/filtro_busca_partidas.dart';
import '../../domain/entities/partida_publica.dart';

class BuscarPartidasState {
  final bool isLoading;
  final bool isSearching;
  final String? errorMessage;
  final FiltroBuscaPartidas filtro;
  final List<PartidaPublica> partidas;
  final BuscaPartidasResultado? resultado;
  final bool filtrosAberto;
  final DateTime? lastSearchAt;

  const BuscarPartidasState({
    this.isLoading = false,
    this.isSearching = false,
    this.errorMessage,
    this.filtro = const FiltroBuscaPartidas(),
    this.partidas = const [],
    this.resultado,
    this.filtrosAberto = false,
    this.lastSearchAt,
  });

  BuscarPartidasState copyWith({
    bool? isLoading,
    bool? isSearching,
    String? errorMessage,
    FiltroBuscaPartidas? filtro,
    List<PartidaPublica>? partidas,
    BuscaPartidasResultado? resultado,
    bool? filtrosAberto,
    DateTime? lastSearchAt,
  }) {
    return BuscarPartidasState(
      isLoading: isLoading ?? this.isLoading,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage ?? this.errorMessage,
      filtro: filtro ?? this.filtro,
      partidas: partidas ?? this.partidas,
      resultado: resultado ?? this.resultado,
      filtrosAberto: filtrosAberto ?? this.filtrosAberto,
      lastSearchAt: lastSearchAt ?? this.lastSearchAt,
    );
  }

  bool get possuiResultados => partidas.isNotEmpty;
  bool get vazio => partidas.isEmpty && !isLoading;
  int get totalPartidas => partidas.length;
  List<PartidaPublica> get partidasDestaque => partidas.where((p) => p.destaque).toList();
  List<PartidaPublica> get partidasComVagas => partidas.where((p) => p.temVagas).toList();
}