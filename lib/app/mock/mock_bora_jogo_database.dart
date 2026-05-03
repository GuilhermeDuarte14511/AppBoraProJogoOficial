import '../../modules/cartinhas/domain/entities/jogador_skills.dart';
import '../../modules/grupos/domain/entities/grupo.dart';
import '../../modules/grupos/domain/entities/grupo_membro.dart';
import '../../modules/notificacoes/domain/entities/notificacao.dart';
import '../../modules/pagamentos/domain/entities/pagamento.dart';
import '../../modules/partidas/domain/entities/partida.dart';
import '../../modules/partidas/domain/entities/partida_jogador.dart';
import '../../modules/usuarios/domain/entities/usuario.dart';
import '../../core/enums/metodo_pagamento_enum.dart';
import '../../core/enums/nivel_carta_enum.dart';
import '../../core/enums/origem_jogador_partida_enum.dart';
import '../../core/enums/papel_membro_enum.dart';
import '../../core/enums/pe_dominante_enum.dart';
import '../../core/enums/posicao_jogador_enum.dart';
import '../../core/enums/status_membro_enum.dart';
import '../../core/enums/status_pagamento_enum.dart';
import '../../core/enums/status_presenca_enum.dart';
import '../../core/enums/tipo_notificacao_enum.dart';

part 'mock_bora_jogo_seed.dart';

class MockBoraJogoDatabase {
  const MockBoraJogoDatabase({
    required this.usuarios,
    required this.skills,
    required this.grupos,
    required this.membros,
    required this.partidas,
    required this.partidaJogadores,
    required this.pagamentos,
    required this.notificacoes,
  });

  factory MockBoraJogoDatabase.seed() => _seedMockBoraJogoDatabase();

  final List<Usuario> usuarios;
  final List<JogadorSkills> skills;
  final List<Grupo> grupos;
  final List<GrupoMembro> membros;
  final List<Partida> partidas;
  final List<PartidaJogador> partidaJogadores;
  final List<Pagamento> pagamentos;
  final List<Notificacao> notificacoes;
}
