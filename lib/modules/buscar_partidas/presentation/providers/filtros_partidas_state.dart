import '../../domain/entities/filtro_busca_partidas.dart';

class FiltrosPartidasState {
  final FiltroBuscaPartidas filtroTemporario;
  final bool isApplying;
  final String? errorMessage;

  const FiltrosPartidasState({
    this.filtroTemporario = const FiltroBuscaPartidas(),
    this.isApplying = false,
    this.errorMessage,
  });

  FiltrosPartidasState copyWith({
    FiltroBuscaPartidas? filtroTemporario,
    bool? isApplying,
    String? errorMessage,
  }) {
    return FiltrosPartidasState(
      filtroTemporario: filtroTemporario ?? this.filtroTemporario,
      isApplying: isApplying ?? this.isApplying,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}