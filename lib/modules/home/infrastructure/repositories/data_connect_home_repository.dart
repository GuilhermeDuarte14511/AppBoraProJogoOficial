import 'package:intl/intl.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/home_dashboard.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/data_connect_home_data_source.dart';

class DataConnectHomeRepository implements HomeRepository {
  const DataConnectHomeRepository({
    required DataConnectHomeDataSource dataSource,
    required AuthRepository authRepository,
  }) : _dataSource = dataSource,
       _authRepository = authRepository;

  final DataConnectHomeDataSource _dataSource;
  final AuthRepository _authRepository;

  @override
  Future<Result<HomeDashboard>> loadDashboard() async {
    final authUser = _authRepository.currentUser;
    if (authUser == null) {
      return const Error(
        Failure(message: 'Entre novamente para carregar sua tela inicial.'),
      );
    }

    try {
      final gruposData = await _dataSource.listarMeusGrupos();
      final usuario = _asMap(gruposData['usuario']);
      final grupos = _asList(usuario?['grupos']);
      final grupo = grupos.isEmpty ? null : _asMap(grupos.first);

      final partidas = grupo == null
          ? <Map<String, dynamic>>[]
          : await _loadPartidas(grupo['id'] as String);
      final proximaPartida = _selectNextMatch(partidas);

      final jogadores = proximaPartida == null
          ? <Map<String, dynamic>>[]
          : await _loadJogadores(proximaPartida['id'] as String);
      final ranking = grupo == null
          ? <Map<String, dynamic>>[]
          : await _loadRanking(grupo['id'] as String);
      final stats = await _loadStats(authUser.uid);

      final jogadorRanking = _findById(ranking, authUser.uid);
      final jogadorPartida = _findByUsuarioId(jogadores, authUser.uid);

      return Success(
        HomeDashboard(
          usuarioId: authUser.uid,
          nomeUsuario:
              _string(usuario?['nome']) ?? authUser.displayName ?? 'Jogador',
          fotoUrl: _string(usuario?['fotoUrl']) ?? authUser.photoUrl,
          overall:
              _int(jogadorRanking?['overall']) ??
              _int(usuario?['overall']) ??
              70,
          posicao:
              _string(jogadorRanking?['posicaoPrincipal']) ??
              _string(usuario?['posicaoPrincipal']) ??
              'ATA',
          gols: stats.gols,
          jogos: stats.jogos,
          assistencias: stats.assistencias,
          proximoJogoId: _string(proximaPartida?['id']),
          proximoJogoTitulo:
              _string(proximaPartida?['titulo']) ?? 'Nenhum jogo agendado',
          proximoJogoLocal:
              _string(proximaPartida?['local']) ??
              _string(grupo?['localPadrao']) ??
              'Local a definir',
          proximoJogoData: _formatDate(
            _string(proximaPartida?['dataHoraInicio']),
          ),
          confirmados: _confirmedCount(jogadores),
          limiteJogadores:
              _int(proximaPartida?['limiteJogadores']) ??
              _int(grupo?['limiteJogadores']) ??
              14,
          presencaConfirmada: _status(jogadorPartida) == 'confirmado',
          financeiroEmDia: true,
          rankingPosicao: _rankingPosition(ranking, authUser.uid),
          evolucaoOverallMes: 0,
          hasNotification: false,
        ),
      );
    } catch (error) {
      return Error(
        Failure(
          message:
              'Não foi possível carregar os dados do Firebase Data Connect.',
          exception: error,
        ),
      );
    }
  }

  @override
  Future<Result<void>> confirmarPresenca(String partidaId) async {
    return _savePresence(partidaId: partidaId, confirm: true);
  }

  @override
  Future<Result<void>> cancelarPresenca(String partidaId) async {
    return _savePresence(partidaId: partidaId, confirm: false);
  }

  Future<Result<void>> _savePresence({
    required String partidaId,
    required bool confirm,
  }) async {
    final authUser = _authRepository.currentUser;
    if (authUser == null) {
      return const Error(
        Failure(message: 'Entre novamente para alterar sua presença.'),
      );
    }

    try {
      final id = '${partidaId}_${authUser.uid}';
      if (confirm) {
        await _dataSource.confirmarPresenca(id: id, partidaId: partidaId);
      } else {
        await _dataSource.cancelarPresenca(id: id, partidaId: partidaId);
      }
      return const Success(null);
    } catch (error) {
      return Error(
        Failure(
          message: 'Não foi possível atualizar sua presença no jogo.',
          exception: error,
        ),
      );
    }
  }

  Future<List<Map<String, dynamic>>> _loadPartidas(String grupoId) async {
    final data = await _dataSource.listarPartidasDoGrupo(grupoId);
    return _asMapList(data['partidas']);
  }

  Future<List<Map<String, dynamic>>> _loadJogadores(String partidaId) async {
    final data = await _dataSource.listarJogadoresDaPartida(partidaId);
    return _asMapList(data['jogadores']);
  }

  Future<List<Map<String, dynamic>>> _loadRanking(String grupoId) async {
    final data = await _dataSource.listarRankingBasico(grupoId);
    return _asMapList(data['ranking']);
  }

  Future<_StatsSummary> _loadStats(String usuarioId) async {
    try {
      final data = await _dataSource.listarMinhasEstatisticas();
      final usuario = _asMap(data['usuario']);
      final stats = _asMapList(usuario?['estatisticas']);
      return _StatsSummary(
        jogos: stats.length,
        gols: stats.fold<int>(
          0,
          (sum, item) => sum + (_int(item['gols']) ?? 0),
        ),
        assistencias: stats.fold<int>(
          0,
          (sum, item) => sum + (_int(item['assistencias']) ?? 0),
        ),
      );
    } catch (_) {
      return const _StatsSummary(jogos: 0, gols: 0, assistencias: 0);
    }
  }

  Map<String, dynamic>? _selectNextMatch(List<Map<String, dynamic>> partidas) {
    final now = DateTime.now();
    final openMatches = partidas.where((partida) {
      final status = _string(partida['status'])?.toLowerCase() ?? '';
      final date = DateTime.tryParse(_string(partida['dataHoraInicio']) ?? '');
      return status != 'finalizada' &&
          status != 'cancelada' &&
          (date == null || date.isAfter(now));
    }).toList();

    openMatches.sort((a, b) {
      final aDate =
          DateTime.tryParse(_string(a['dataHoraInicio']) ?? '') ??
          DateTime(2100);
      final bDate =
          DateTime.tryParse(_string(b['dataHoraInicio']) ?? '') ??
          DateTime(2100);
      return aDate.compareTo(bDate);
    });

    return openMatches.isNotEmpty
        ? openMatches.first
        : (partidas.isEmpty ? null : partidas.first);
  }

  int _confirmedCount(List<Map<String, dynamic>> jogadores) {
    return jogadores
        .where((jogador) => _status(jogador) == 'confirmado')
        .length;
  }

  int _rankingPosition(List<Map<String, dynamic>> ranking, String userId) {
    final index = ranking.indexWhere((item) => item['id'] == userId);
    return index < 0 ? 0 : index + 1;
  }

  Map<String, dynamic>? _findById(List<Map<String, dynamic>> items, String id) {
    for (final item in items) {
      if (item['id'] == id) return item;
    }
    return null;
  }

  Map<String, dynamic>? _findByUsuarioId(
    List<Map<String, dynamic>> items,
    String usuarioId,
  ) {
    for (final item in items) {
      if (item['usuarioId'] == usuarioId) return item;
    }
    return null;
  }

  String _formatDate(String? timestamp) {
    final date = DateTime.tryParse(timestamp ?? '')?.toLocal();
    if (date == null) return 'Data a definir';

    final today = DateTime.now();
    final time = DateFormat('HH:mm').format(date);
    if (date.year == today.year &&
        date.month == today.month &&
        date.day == today.day) {
      return 'Hoje, $time';
    }
    return '${DateFormat('dd/MM').format(date)}, $time';
  }

  String? _status(Map<String, dynamic>? item) {
    return _string(item?['statusPresenca'])?.toLowerCase();
  }

  static List<dynamic> _asList(Object? value) {
    return value is List ? value : const [];
  }

  static List<Map<String, dynamic>> _asMapList(Object? value) {
    return _asList(
      value,
    ).map(_asMap).whereType<Map<String, dynamic>>().toList();
  }

  static Map<String, dynamic>? _asMap(Object? value) {
    return value is Map<String, dynamic> ? value : null;
  }

  static String? _string(Object? value) {
    return value is String && value.trim().isNotEmpty ? value : null;
  }

  static int? _int(Object? value) {
    return value is int ? value : int.tryParse(value?.toString() ?? '');
  }
}

class _StatsSummary {
  const _StatsSummary({
    required this.jogos,
    required this.gols,
    required this.assistencias,
  });

  final int jogos;
  final int gols;
  final int assistencias;
}
