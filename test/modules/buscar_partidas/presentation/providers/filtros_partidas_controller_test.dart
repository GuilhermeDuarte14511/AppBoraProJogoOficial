import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bora_jogo/core/enums/buscar_partidas_enums.dart';
import 'package:bora_jogo/modules/buscar_partidas/presentation/providers/filtros_partidas_controller.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
  });

  tearDown(() {
    container.dispose();
  });

  test('Deve iniciar o FiltrosPartidasController com valores default', () {
    final state = container.read(filtrosPartidasControllerProvider);
    expect(state.filtroTemporario.distanciaMaximaKm, 15.0);
    expect(state.filtroTemporario.tiposPiso.isEmpty, true);
    expect(state.filtroTemporario.niveisTecnicos.isEmpty, true);
  });

  test('Deve atualizar a distancia corretamente', () {
    final controller = container.read(filtrosPartidasControllerProvider.notifier);
    
    controller.updateDistancia(30.0);
    
    final state = container.read(filtrosPartidasControllerProvider);
    expect(state.filtroTemporario.distanciaMaximaKm, 30.0);
  });

  test('Deve alternar(toggle) o TipoPiso corretamente', () {
    final controller = container.read(filtrosPartidasControllerProvider.notifier);
    
    // Adiciona o primeiro
    controller.toggleTipoPiso(TipoPisoEnum.society);
    expect(container.read(filtrosPartidasControllerProvider).filtroTemporario.tiposPiso.contains(TipoPisoEnum.society), true);
    expect(container.read(filtrosPartidasControllerProvider).filtroTemporario.tiposPiso.length, 1);

    // Remove ligando o toggle na mesma flag
    controller.toggleTipoPiso(TipoPisoEnum.society);
    expect(container.read(filtrosPartidasControllerProvider).filtroTemporario.tiposPiso.isEmpty, true);
  });

  test('Deve limpar os filtros corretamente', () {
    final controller = container.read(filtrosPartidasControllerProvider.notifier);
    
    // Modifica
    controller.updateDistancia(25.0);
    controller.toggleTipoPiso(TipoPisoEnum.areia);
    
    // Limpa
    controller.limpar();
    final state = container.read(filtrosPartidasControllerProvider);

    expect(state.filtroTemporario.distanciaMaximaKm, 15.0); // valor inicial
    expect(state.filtroTemporario.tiposPiso.isEmpty, true);
  });
}
