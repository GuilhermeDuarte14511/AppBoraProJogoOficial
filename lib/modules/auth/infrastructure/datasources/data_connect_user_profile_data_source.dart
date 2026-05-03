import 'dart:convert';

import 'package:firebase_data_connect/firebase_data_connect.dart';

class DataConnectUserProfileDataSource {
  const DataConnectUserProfileDataSource(this._dataConnect);

  final FirebaseDataConnect _dataConnect;

  Future<void> saveBasicProfile({
    required String nome,
    required String apelido,
    required String email,
    required String? telefone,
    required String cidade,
    required String posicaoPrincipal,
    required String peDominante,
    required int nivelTecnicoInicial,
    required int overall,
    required String nivelCarta,
  }) async {
    await _dataConnect.mutation<Map<String, dynamic>, Map<String, dynamic>>(
      'SalvarPerfilUsuarioBasico',
      _decodeMap,
      _encodeMap,
      {
        'nome': nome,
        'apelido': apelido,
        'email': email,
        'telefone': telefone,
        'cidade': cidade,
        'posicaoPrincipal': posicaoPrincipal,
        'peDominante': peDominante,
        'nivelTecnicoInicial': nivelTecnicoInicial,
        'overall': overall,
        'nivelCarta': nivelCarta,
      },
    ).execute();
  }

  static Map<String, dynamic> _decodeMap(dynamic json) {
    return jsonDecode(json as String) as Map<String, dynamic>;
  }

  static String _encodeMap(Map<String, dynamic> vars) => jsonEncode(vars);
}
