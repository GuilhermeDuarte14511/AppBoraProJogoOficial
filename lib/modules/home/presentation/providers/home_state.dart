class HomeState {
  const HomeState({
    this.usuarioId = '',
    this.nomeUsuario = 'João Silva',
    this.fotoUrl,
    this.overall = 85,
    this.posicao = 'ATA',
    this.gols = 142,
    this.jogos = 56,
    this.assistencias = 38,
    this.proximoJogoId,
    this.proximoJogoTitulo = 'Pelada Quarta 21h',
    this.proximoJogoLocal = 'Arena Soccer Club',
    this.proximoJogoData = 'Hoje, 21:00',
    this.confirmados = 12,
    this.limiteJogadores = 14,
    this.presencaConfirmada = false,
    this.financeiroEmDia = true,
    this.rankingPosicao = 12,
    this.evolucaoOverallMes = 4,
    this.hasNotification = true,
    this.isLoading = false,
    this.errorMessage,
  });

  final String usuarioId;
  final String nomeUsuario;
  final String? fotoUrl;
  final int overall;
  final String posicao;
  final int gols;
  final int jogos;
  final int assistencias;
  final String? proximoJogoId;
  final String proximoJogoTitulo;
  final String proximoJogoLocal;
  final String proximoJogoData;
  final int confirmados;
  final int limiteJogadores;
  final bool presencaConfirmada;
  final bool financeiroEmDia;
  final int rankingPosicao;
  final int evolucaoOverallMes;
  final bool hasNotification;
  final bool isLoading;
  final String? errorMessage;

  bool get hasNextGame => proximoJogoTitulo.trim().isNotEmpty;
  bool get isFreshPlayer => jogos == 0 && gols == 0 && assistencias == 0;

  HomeState copyWith({
    String? usuarioId,
    String? nomeUsuario,
    String? fotoUrl,
    int? overall,
    String? posicao,
    int? gols,
    int? jogos,
    int? assistencias,
    String? proximoJogoId,
    String? proximoJogoTitulo,
    String? proximoJogoLocal,
    String? proximoJogoData,
    int? confirmados,
    int? limiteJogadores,
    bool? presencaConfirmada,
    bool? financeiroEmDia,
    int? rankingPosicao,
    int? evolucaoOverallMes,
    bool? hasNotification,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      usuarioId: usuarioId ?? this.usuarioId,
      nomeUsuario: nomeUsuario ?? this.nomeUsuario,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      overall: overall ?? this.overall,
      posicao: posicao ?? this.posicao,
      gols: gols ?? this.gols,
      jogos: jogos ?? this.jogos,
      assistencias: assistencias ?? this.assistencias,
      proximoJogoId: proximoJogoId ?? this.proximoJogoId,
      proximoJogoTitulo: proximoJogoTitulo ?? this.proximoJogoTitulo,
      proximoJogoLocal: proximoJogoLocal ?? this.proximoJogoLocal,
      proximoJogoData: proximoJogoData ?? this.proximoJogoData,
      confirmados: confirmados ?? this.confirmados,
      limiteJogadores: limiteJogadores ?? this.limiteJogadores,
      presencaConfirmada: presencaConfirmada ?? this.presencaConfirmada,
      financeiroEmDia: financeiroEmDia ?? this.financeiroEmDia,
      rankingPosicao: rankingPosicao ?? this.rankingPosicao,
      evolucaoOverallMes: evolucaoOverallMes ?? this.evolucaoOverallMes,
      hasNotification: hasNotification ?? this.hasNotification,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
