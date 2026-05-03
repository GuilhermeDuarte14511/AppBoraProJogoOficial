part of 'mock_bora_jogo_database.dart';

MockBoraJogoDatabase _seedMockBoraJogoDatabase() {
  final createdAt = DateTime(2026, 4, 30, 18);
  final gameStart = DateTime(2026, 4, 30, 21);
  final usuarios = [
    _usuario(
      'joao',
      'João Silva',
      'J10',
      PosicaoJogadorEnum.atacante,
      82,
      10,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'lucas',
      'Lucas Martins',
      'Lukinha',
      PosicaoJogadorEnum.meia,
      78,
      8,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'pedro',
      'Pedro Souza',
      'Paredão',
      PosicaoJogadorEnum.goleiro,
      84,
      1,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'rafael',
      'Rafael Torres',
      'Rafa',
      PosicaoJogadorEnum.zagueiro,
      76,
      3,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'bruno',
      'Bruno Lima',
      'Canhoto',
      PosicaoJogadorEnum.ponta,
      80,
      11,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'diego',
      'Diego Alves',
      'Motorzinho',
      PosicaoJogadorEnum.volante,
      75,
      5,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'marcos',
      'Marcos Silva',
      'Marquinhos',
      PosicaoJogadorEnum.atacante,
      88,
      9,
      NivelCartaEnum.especial,
      createdAt,
    ),
    _usuario(
      'andre',
      'André Rocha',
      'Maestro',
      PosicaoJogadorEnum.meia,
      83,
      7,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'carlos',
      'Carlos Nunes',
      'Cadu',
      PosicaoJogadorEnum.lateral,
      74,
      2,
      NivelCartaEnum.prata,
      createdAt,
    ),
    _usuario(
      'felipe',
      'Felipe Prado',
      'Fê',
      PosicaoJogadorEnum.zagueiro,
      77,
      4,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'thiago',
      'Thiago Reis',
      'Tigre',
      PosicaoJogadorEnum.volante,
      79,
      6,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'victor',
      'Victor Hugo',
      'VH',
      PosicaoJogadorEnum.ponta,
      81,
      17,
      NivelCartaEnum.ouro,
      createdAt,
    ),
    _usuario(
      'renan',
      'Renan Costa',
      'Renan',
      PosicaoJogadorEnum.coringa,
      73,
      14,
      NivelCartaEnum.prata,
      createdAt,
    ),
    _usuario(
      'leo',
      'Leonardo Ramos',
      'Léo',
      PosicaoJogadorEnum.goleiro,
      79,
      12,
      NivelCartaEnum.ouro,
      createdAt,
    ),
  ];

  return MockBoraJogoDatabase(
    usuarios: usuarios,
    skills: usuarios.map(_skillsFor).toList(),
    grupos: [
      Grupo(
        id: 'grupo-pelada-quarta',
        nome: 'Pelada Quarta 21h',
        descricao: 'Pelada semanal com mensalistas, convidados e ranking.',
        fotoUrl: null,
        cidade: 'São Paulo',
        localPadrao: 'Arena Soccer Club',
        diaSemana: 'Quarta-feira',
        horarioPadrao: '21:00',
        duracaoMinutos: 90,
        valorMensal: 120,
        valorAvulso: 30,
        limiteJogadores: 14,
        criadoPor: 'joao',
        permiteConvidados: true,
        exigeAprovacaoExternos: true,
        permiteRanking: true,
        permiteEvolucaoCartinha: true,
        ativo: true,
        createdAt: createdAt,
        updatedAt: createdAt,
      ),
    ],
    membros: usuarios.map((user) {
      return GrupoMembro(
        id: 'membro-${user.id}',
        grupoId: 'grupo-pelada-quarta',
        usuarioId: user.id,
        papel: user.id == 'joao'
            ? PapelMembroEnum.dono
            : PapelMembroEnum.jogador,
        status: StatusMembroEnum.ativo,
        mensalista: user.id != 'renan',
        dataEntrada: createdAt,
        createdAt: createdAt,
        updatedAt: createdAt,
      );
    }).toList(),
    partidas: [Partida.fake(limiteJogadores: 14)],
    partidaJogadores: usuarios.take(12).map((user) {
      return PartidaJogador(
        id: 'pj-${user.id}',
        partidaId: 'p1',
        usuarioId: user.id,
        statusPresenca: StatusPresencaEnum.confirmado,
        origem: user.id == 'renan'
            ? OrigemJogadorPartidaEnum.avulso
            : OrigemJogadorPartidaEnum.mensalista,
        ordemListaEspera: null,
        confirmadoEm: gameStart.subtract(const Duration(hours: 2)),
        createdAt: createdAt,
        updatedAt: createdAt,
      );
    }).toList(),
    pagamentos: [
      _pagamento(
        'pag-joao',
        'joao',
        120,
        StatusPagamentoEnum.pago,
        MetodoPagamentoEnum.pixManual,
        createdAt,
      ),
      _pagamento(
        'pag-lucas',
        'lucas',
        120,
        StatusPagamentoEnum.pendente,
        MetodoPagamentoEnum.pixManual,
        createdAt,
      ),
      _pagamento(
        'pag-pedro',
        'pedro',
        120,
        StatusPagamentoEnum.pago,
        MetodoPagamentoEnum.dinheiro,
        createdAt,
      ),
    ],
    notificacoes: [
      Notificacao(
        id: 'notif-1',
        usuarioId: 'joao',
        titulo: 'Presença confirmada',
        mensagem: 'Você está confirmado na Pelada Quarta 21h.',
        tipo: TipoNotificacaoEnum.confirmacaoPresenca,
        lida: false,
        createdAt: createdAt,
      ),
    ],
  );
}

Usuario _usuario(
  String id,
  String nome,
  String apelido,
  PosicaoJogadorEnum posicao,
  int overall,
  int camisa,
  NivelCartaEnum nivelCarta,
  DateTime createdAt,
) {
  return Usuario(
    id: id,
    authId: 'auth-$id',
    nome: nome,
    apelido: apelido,
    email: '$id@borajogo.app',
    telefone: null,
    fotoUrl: null,
    cidade: 'São Paulo',
    posicaoPrincipal: posicao,
    posicoesSecundarias: const [],
    peDominante: id == 'bruno'
        ? PeDominanteEnum.esquerdo
        : PeDominanteEnum.direito,
    nivelTecnicoInicial: overall,
    numeroCamisa: camisa,
    ativo: true,
    createdAt: createdAt,
    updatedAt: createdAt,
    overall: overall,
    nivelCarta: nivelCarta,
  );
}

JogadorSkills _skillsFor(Usuario user) {
  final base = user.overall;
  final isGoalkeeper = user.posicaoPrincipal == PosicaoJogadorEnum.goleiro;
  return JogadorSkills(
    id: 'skills-${user.id}',
    usuarioId: user.id,
    ritmo: isGoalkeeper ? 45 : (base + 3).clamp(0, 99),
    finalizacao: isGoalkeeper ? 20 : (base + 1).clamp(0, 99),
    passe: (base - 2).clamp(0, 99),
    drible: isGoalkeeper ? 55 : (base + 2).clamp(0, 99),
    defesa: isGoalkeeper ? 70 : (base - 10).clamp(0, 99),
    fisico: (base - 1).clamp(0, 99),
    reflexo: isGoalkeeper ? (base + 6).clamp(0, 99) : 50,
    posicionamento: isGoalkeeper
        ? (base + 4).clamp(0, 99)
        : (base - 3).clamp(0, 99),
    saidaBola: isGoalkeeper ? (base - 4).clamp(0, 99) : 55,
    agilidade: isGoalkeeper ? (base + 1).clamp(0, 99) : (base + 2).clamp(0, 99),
    overall: user.overall,
    nivelCarta: user.nivelCarta,
    updatedAt: user.updatedAt,
  );
}

Pagamento _pagamento(
  String id,
  String usuarioId,
  double valor,
  StatusPagamentoEnum status,
  MetodoPagamentoEnum metodo,
  DateTime createdAt,
) {
  return Pagamento(
    id: id,
    grupoId: 'grupo-pelada-quarta',
    usuarioId: usuarioId,
    partidaId: null,
    competencia: '2026-04',
    valor: valor,
    metodoPagamento: metodo,
    status: status,
    pagoEm: status == StatusPagamentoEnum.pago ? createdAt : null,
    registradoPor: 'joao',
    observacao: null,
    createdAt: createdAt,
    updatedAt: createdAt,
  );
}
