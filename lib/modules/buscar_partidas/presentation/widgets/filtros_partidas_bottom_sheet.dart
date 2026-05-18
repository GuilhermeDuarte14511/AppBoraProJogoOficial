
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../core/enums/buscar_partidas_enums.dart";
import "../providers/buscar_partidas_providers.dart";
import "../providers/filtros_partidas_controller.dart";

class FiltrosPartidasBottomSheet extends ConsumerStatefulWidget {
  const FiltrosPartidasBottomSheet({super.key});

  @override
  ConsumerState<FiltrosPartidasBottomSheet> createState() => _FiltrosPartidasBottomSheetState();
}

class _FiltrosPartidasBottomSheetState extends ConsumerState<FiltrosPartidasBottomSheet> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final currentFilter = ref.read(buscarPartidasControllerProvider).filtro;
      ref.read(filtrosPartidasControllerProvider.notifier).carregarFiltroInicial(currentFilter);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(filtrosPartidasControllerProvider);
    final controller = ref.read(filtrosPartidasControllerProvider.notifier);

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF192238),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      ),
      padding: const EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("FILTROS", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context)),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle("Distância Máxima: ${state.filtroTemporario.distanciaMaximaKm.toInt()} km"),
                  Slider(
                    value: state.filtroTemporario.distanciaMaximaKm,
                    min: 5,
                    max: 50,
                    divisions: 9,
                    activeColor: const Color(0xFF3CE12D),
                    inactiveColor: Colors.white24,
                    onChanged: (val) => controller.updateDistancia(val),
                  ),
                  const SizedBox(height: 24),
                  
                  _buildSectionTitle("Tipo de Piso"),
                  Wrap(
                    spacing: 8,
                    children: TipoPisoEnum.values.map((piso) {
                      final isSelected = state.filtroTemporario.tiposPiso.contains(piso);
                      return FilterChip(
                        label: Text(piso.name.toUpperCase()),
                        selected: isSelected,
                        selectedColor: const Color(0xFF3CE12D).withValues(alpha: 0.2),
                        checkmarkColor: const Color(0xFF3CE12D),
                        backgroundColor: Colors.white12,
                        labelStyle: TextStyle(color: isSelected ? const Color(0xFF3CE12D) : Colors.white70),
                        onSelected: (_) => controller.toggleTipoPiso(piso),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  _buildSectionTitle("Nível Técnico"),
                  Wrap(
                    spacing: 8,
                    children: NivelTecnicoPartidaEnum.values.map((nivel) {
                      final isSelected = state.filtroTemporario.niveisTecnicos.contains(nivel);
                      return FilterChip(
                        label: Text(nivel.name.toUpperCase()),
                        selected: isSelected,
                        selectedColor: const Color(0xFF3CE12D).withValues(alpha: 0.2),
                        checkmarkColor: const Color(0xFF3CE12D),
                        backgroundColor: Colors.white12,
                        labelStyle: TextStyle(color: isSelected ? const Color(0xFF3CE12D) : Colors.white70),
                        onSelected: (_) => controller.toggleNivelTecnico(nivel),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    controller.limpar();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white30),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text("LIMPAR"),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(buscarPartidasControllerProvider.notifier).applyFilters(state.filtroTemporario);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3CE12D),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text("APLICAR", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }
}
