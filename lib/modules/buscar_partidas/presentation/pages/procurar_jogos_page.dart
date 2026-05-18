import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../providers/buscar_partidas_providers.dart';
import '../widgets/partida_publica_card.dart';

class ProcurarJogosPage extends ConsumerStatefulWidget {
  const ProcurarJogosPage({super.key});

  @override
  ConsumerState<ProcurarJogosPage> createState() => _ProcurarJogosPageState();
}

class _ProcurarJogosPageState extends ConsumerState<ProcurarJogosPage> {
  int _tabIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final MapController _mapController = MapController();
  
  Position? _currentPosition;
  String _currentAddress = 'Onde você quer jogar?';
  Timer? _debounce;
  List<dynamic> _addressPredictions = [];
  bool _isSearchingAddress = false;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _checkLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition();
      setState(() {
        _currentPosition = position;
        _currentAddress = 'Localização Atual';
      });
      _mapController.move(LatLng(position.latitude, position.longitude), 13.0);
    } catch (e) {
      debugPrint('Erro ao pegar localização: $e');
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    
    if (query.isEmpty) {
      setState(() {
        _addressPredictions = [];
        _isSearchingAddress = false;
      });
      return;
    }

    setState(() => _isSearchingAddress = true);
    
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final uri = Uri.parse('https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5&countrycodes=BR');
      try {
        final response = await http.get(uri, headers: {'User-Agent': 'BoraProJogoApp/1.0'});
        if (response.statusCode == 200) {
          final data = json.decode(response.body) as List;
          setState(() {
            _addressPredictions = data;
            _isSearchingAddress = false;
          });
        }
      } catch (e) {
        setState(() => _isSearchingAddress = false);
      }
    });
  }

  void _onSelectAddress(dynamic prediction) {
    final lat = double.parse(prediction['lat']);
    final lon = double.parse(prediction['lon']);
    
    setState(() {
      _currentPosition = Position(
         latitude: lat, longitude: lon,
         timestamp: DateTime.now(), accuracy: 1, altitude: 0, heading: 0, speed: 0, speedAccuracy: 0, altitudeAccuracy: 1, headingAccuracy: 1,
      );
      _currentAddress = prediction['display_name'].toString().split(',').first;
      _addressPredictions = [];
      _searchController.clear();
      FocusScope.of(context).unfocus();
    });
    
    _mapController.move(LatLng(lat, lon), 13.0);
    ref.read(buscarPartidasControllerProvider.notifier).loadInitial();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(buscarPartidasControllerProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0B1326),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1326),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text('Procurar Jogos', style: TextStyle(color: Colors.white, fontFamily: 'Lexend', fontWeight: FontWeight.w600, fontSize: 20)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.tune, color: Color(0xFFABD600)),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF171F33),
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Buscar por localização, nome...',
                  hintStyle: const TextStyle(color: Color(0xFF8E9379)),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF8E9379)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  suffixIcon: _isSearchingAddress 
                   ? const Padding(padding: EdgeInsets.all(12), child: SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFABD600))))
                   : _searchController.text.isNotEmpty
                     ? IconButton(icon: const Icon(Icons.close, color: Color(0xFF8E9379)), onPressed: () {
                         _searchController.clear();
                         _onSearchChanged('');
                       })
                     : null,
                ),
              ),
            ),
          ),
          
          if (_addressPredictions.isNotEmpty)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFF131B2E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _addressPredictions.length,
                separatorBuilder: (context, index) => const Divider(color: Color(0xFF2D3449), height: 1),
                itemBuilder: (context, index) {
                  final pred = _addressPredictions[index];
                  return ListTile(
                    leading: const Icon(Icons.location_on, color: Color(0xFFABD600)),
                    title: Text(pred['display_name'], style: const TextStyle(color: Colors.white, fontSize: 14), maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () => _onSelectAddress(pred),
                  );
                },
              ),
            ),
            
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.location_on_outlined, color: Color(0xFF8E9379), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _currentAddress,
                    style: const TextStyle(color: Color(0xFFDAE2FD), fontSize: 14, fontFamily: 'Inter'),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF131B2E),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tabIndex = 0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: _tabIndex == 0 ? const Color(0xFF31394D) : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Lista',
                          style: TextStyle(
                            color: _tabIndex == 0 ? Colors.white : const Color(0xFF8E9379),
                            fontWeight: _tabIndex == 0 ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tabIndex = 1),
                      child: Container(
                        decoration: BoxDecoration(
                          color: _tabIndex == 1 ? const Color(0xFF31394D) : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Mapa',
                          style: TextStyle(
                            color: _tabIndex == 1 ? Colors.white : const Color(0xFF8E9379),
                            fontWeight: _tabIndex == 1 ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),

          Expanded(
            child: _tabIndex == 0
                ? _buildList(state)
                : _buildMap(state),
          ),
        ],
      ),
    );
  }

  Widget _buildList(BuscarPartidasState state) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFFABD600)));
    }
    
    if (state.partidas.isEmpty) {
      return const Center(child: Text('Nenhuma partida nas proximidades.', style: TextStyle(color: Color(0xFF8E9379))));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: state.partidas.length,
      itemBuilder: (context, index) {
        return PartidaPublicaCard(partida: state.partidas[index]);
      },
    );
  }

  Widget _buildMap(BuscarPartidasState state) {
    final markers = state.partidas
        .where((p) => p.local.latitude != null && p.local.longitude != null)
        .map<Marker>((partida) {
      return Marker(
        point: LatLng(partida.local.latitude!, partida.local.longitude!),
        width: 40,
        height: 40,
        child: const Icon(
          Icons.sports_soccer,
          color: Color(0xFFABD600),
          size: 32.0,
        ),
      );
    }).toList();

    if (_currentPosition != null) {
      markers.add(Marker(
        point: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
        width: 20,
        height: 20,
        child: Container(decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle)),
      ));
    }

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: _currentPosition != null 
          ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
          : const LatLng(-23.550520, -46.633308),
        initialZoom: 13.0,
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
    );
  }
}