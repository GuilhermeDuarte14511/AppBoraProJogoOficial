import "../../domain/entities/filtro_busca_partidas.dart";
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/enums/buscar_partidas_enums.dart';
import '../../domain/entities/partida_publica.dart';
import 'filtros_partidas_state.dart';

class FiltrosPartidasController extends Notifier<FiltrosPartidasState> {
  @override
  FiltrosPartidasState build() => const FiltrosPartidasState();

  void carregarFiltroInicial(FiltroBuscaPartidas filtroInicial) {
    state = state.copyWith(filtroTemporario: filtroInicial);
  }

  void toggleTipoPartida(TipoPartidaEnum tipo) {
    final novos = List<TipoPartidaEnum>.from(state.filtroTemporario.tiposPartida);
    novos.contains(tipo) ? novos.remove(tipo) : novos.add(tipo);
    state = state.copyWith(filtroTemporario: state.filtroTemporario.copiarCom(tiposPartida: novos));
  }

  void toggleTipoPiso(TipoPisoEnum piso) {
    state = state.copyWith(filtroTemporario: state.filtroTemporario.alternarTipoPiso(piso));
  }

  void togglePeriodo(PeriodoPartidaEnum periodo) {
    final novos = List<PeriodoPartidaEnum>.from(state.filtroTemporario.periodos);
    novos.contains(periodo) ? novos.remove(periodo) : novos.add(periodo);
    state = state.copyWith(filtroTemporario: state.filtroTemporario.copiarCom(periodos: novos));
  }

  void toggleNivelTecnico(NivelTecnicoPartidaEnum nivel) {
    final novos = List<NivelTecnicoPartidaEnum>.from(state.filtroTemporario.niveisTecnicos);
    novos.contains(nivel) ? novos.remove(nivel) : novos.add(nivel);
    state = state.copyWith(filtroTemporario: state.filtroTemporario.copiarCom(niveisTecnicos: novos));
  }

  void updatePrecoRange(double min, double max) {
    state = state.copyWith(
      filtroTemporario: state.filtroTemporario.copiarCom(
        precoMinimo: Money(min),
        precoMaximo: Money(max),
      ),
    );
  }

  void updateDistancia(double km) {
    state = state.copyWith(filtroTemporario: state.filtroTemporario.atualizarDistancia(km));
  }

  void limpar() {
    state = state.copyWith(filtroTemporario: const FiltroBuscaPartidas());
  }
}

final filtrosPartidasControllerProvider = NotifierProvider<FiltrosPartidasController, FiltrosPartidasState>(FiltrosPartidasController.new);