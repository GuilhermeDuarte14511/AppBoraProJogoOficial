import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../domain/entities/partida_publica.dart';
import '../providers/buscar_partidas_providers.dart';
import '../widgets/partida_publica_card.dart';

class MapaPartidasPage extends ConsumerStatefulWidget {
  const MapaPartidasPage({super.key});

  @override
  ConsumerState<MapaPartidasPage> createState() => _MapaPartidasPageState();
}

class _MapaPartidasPageState extends ConsumerState<MapaPartidasPage> {
  final MapController _mapController = MapController();
  final LatLng _center = const LatLng(-23.550520, -46.633308); // Centro padrão (SP)
  PartidaPublica? _partidaSelecionada;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(buscarPartidasControllerProvider);

    final List<Marker> markers = state.partidas
        .where((p) => p.local.latitude != null && p.local.longitude != null)
        .map((partida) {
      return Marker(
        point: LatLng(partida.local.latitude!, partida.local.longitude!),
        width: 40,
        height: 40,
        child: GestureDetector(
          onTap: () {
            setState(() {
              _partidaSelecionada = partida;
            });
            _mapController.move(
              LatLng(partida.local.latitude!, partida.local.longitude!),
              15.0,
            );
          },
          child: const Icon(
            Icons.location_on,
            color: Color(0xFFB7FF00),
            size: 40.0,
          ),
        ),
      );
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Mapa de Partidas', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0F172A),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: 11.0,
              onTap: (tapPosition, point) {
                setState(() {
                  _partidaSelecionada = null; // Oculta o card se clicar no vazio
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'br.com.borajogo.bora_jogo',
              ),
              MarkerLayer(
                markers: markers,
              ),
            ],
          ),
          
          if (state.isLoading)
            const Center(
              child: CircularProgressIndicator(color: Color(0xFFB7FF00)),
            ),

          if (_partidaSelecionada != null)
            Positioned(
              bottom: 30,
              left: 16,
              right: 16,
              child: GestureDetector(
                onTap: () {
                  // context.push('/partida/${_partidaSelecionada!.id}');
                },
                child: PartidaPublicaCard(partida: _partidaSelecionada!),
              ),
            ),
        ],
      ),
    );
  }
}
