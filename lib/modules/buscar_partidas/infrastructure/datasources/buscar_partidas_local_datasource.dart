import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/filtro_busca_partidas.dart';
import '../models/models.dart';

const String _kPartidasCacheKey = 'CACHE_PARTIDAS_BUSCA';

class BuscarPartidasLocalDataSource {
  final SharedPreferences sharedPreferences;

  BuscarPartidasLocalDataSource(this.sharedPreferences);

  Future<void> cachePartidas(List<PartidaPublicaModel> partidas) async {
    final List<Map<String, dynamic>> jsonList = partidas.map((p) => p.toJson()).toList();
    final jsonString = jsonEncode(jsonList);
    await sharedPreferences.setString(_kPartidasCacheKey, jsonString);
  }

  Future<List<PartidaPublicaModel>> getCachedPartidas(FiltroBuscaPartidas filtro) async {
    final jsonString = sharedPreferences.getString(_kPartidasCacheKey);
    if (jsonString != null && jsonString.isNotEmpty) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      final mappedList = jsonList.map((json) => PartidaPublicaModel.fromJson(json as Map<String, dynamic>)).toList();
      
      // Filtro em memória simulando o banco
      return mappedList.where((partida) {
        if (filtro.termoBusca != null && filtro.termoBusca!.isNotEmpty) {
          if (!partida.titulo.toLowerCase().contains(filtro.termoBusca!.toLowerCase())) {
            return false;
          }
        }
        if (filtro.filtraPreco) {
          if (partida.valorPorJogador > filtro.precoMaximo.value) {
            return false;
          }
        }
        return true;
      }).toList();
    }
    return [];
  }
}
