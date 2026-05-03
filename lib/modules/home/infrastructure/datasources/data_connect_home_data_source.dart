import 'dart:convert';

import 'package:firebase_data_connect/firebase_data_connect.dart';

class DataConnectHomeDataSource {
  const DataConnectHomeDataSource(this._dataConnect);

  final FirebaseDataConnect _dataConnect;

  Future<Map<String, dynamic>> listarMeusGrupos() async {
    final result = await _dataConnect
        .query<Map<String, dynamic>, void>(
          'ListarMeusGrupos',
          _decodeMap,
          emptySerializer,
          null,
        )
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);

    return result.data;
  }

  Future<Map<String, dynamic>> listarPartidasDoGrupo(String grupoId) async {
    final result = await _queryWithVariables(
      operation: 'ListarPartidasDoGrupo',
      variables: {'grupoId': grupoId},
    );
    return result;
  }

  Future<Map<String, dynamic>> listarJogadoresDaPartida(String partidaId) {
    return _queryWithVariables(
      operation: 'ListarJogadoresDaPartida',
      variables: {'partidaId': partidaId},
    );
  }

  Future<Map<String, dynamic>> listarRankingBasico(String grupoId) {
    return _queryWithVariables(
      operation: 'ListarRankingBasico',
      variables: {'grupoId': grupoId, 'limite': 200},
    );
  }

  Future<Map<String, dynamic>> listarMinhasEstatisticas() async {
    final result = await _dataConnect
        .query<Map<String, dynamic>, void>(
          'ListarMinhasEstatisticas',
          _decodeMap,
          emptySerializer,
          null,
        )
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);

    return result.data;
  }

  Future<void> confirmarPresenca({
    required String id,
    required String partidaId,
  }) {
    return _presenceMutation(
      operation: 'ConfirmarPresencaJogo',
      id: id,
      partidaId: partidaId,
    );
  }

  Future<void> cancelarPresenca({
    required String id,
    required String partidaId,
  }) {
    return _presenceMutation(
      operation: 'CancelarPresencaJogo',
      id: id,
      partidaId: partidaId,
    );
  }

  Future<Map<String, dynamic>> _queryWithVariables({
    required String operation,
    required Map<String, dynamic> variables,
  }) async {
    final result = await _dataConnect
        .query<Map<String, dynamic>, Map<String, dynamic>>(
          operation,
          _decodeMap,
          _encodeMap,
          variables,
        )
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly);
    return result.data;
  }

  Future<void> _presenceMutation({
    required String operation,
    required String id,
    required String partidaId,
  }) async {
    await _dataConnect.mutation<Map<String, dynamic>, Map<String, dynamic>>(
      operation,
      _decodeMap,
      _encodeMap,
      {'id': id, 'partidaId': partidaId},
    ).execute();
  }

  static Map<String, dynamic> _decodeMap(dynamic json) {
    return jsonDecode(json as String) as Map<String, dynamic>;
  }

  static String _encodeMap(Map<String, dynamic> vars) => jsonEncode(vars);
}
