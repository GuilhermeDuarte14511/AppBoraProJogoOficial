import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/buscar_partidas_providers.dart';
import '../widgets/partida_publica_card.dart';

class ResultadosPartidasPage extends ConsumerWidget {
  const ResultadosPartidasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buscarPartidasControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF07111F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF07111F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text('Resultados', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: const Color(0xFFB7FF00).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                    child: Text(' Partidas', style: const TextStyle(color: Color(0xFFB7FF00), fontWeight: FontWeight.bold)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.map, color: Color(0xFFB7FF00)),
                    onPressed: () => context.push('/buscar/mapa'),
                    tooltip: 'Ver no Mapa',
                  ),
                ],
              ),
            ),
            Expanded(
              child: state.isLoading || state.isSearching
                ? ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Shimmer.fromColors(
                        baseColor: const Color(0xFF192238),
                        highlightColor: const Color(0xFF222B45),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          height: 154,
                          decoration: BoxDecoration(
                            color: const Color(0xFF192238),
                            borderRadius: BorderRadius.circular(16)
                          ),
                        ),
                      );
                    },
                  )
                : state.vazio
                  ? const Center(child: Text('Nenhum resultado encontrado para os filtros atuais.', style: TextStyle(color: Colors.white54)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                      itemCount: state.partidas.length,
                      itemBuilder: (context, index) {
                        return PartidaPublicaCard(partida: state.partidas[index]).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0, duration: 400.ms, curve: Curves.easeOutQuad);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}