import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import 'first_access_progress.dart';
import 'perfil_esportivo.dart';
import 'perfil_tecnico.dart';

class FirstAccessSnapshot {
  const FirstAccessSnapshot({
    required this.progress,
    this.perfilEsportivo,
    this.perfilTecnico,
    this.skills,
    this.cartinha,
  });

  final FirstAccessProgress progress;
  final PerfilEsportivo? perfilEsportivo;
  final PerfilTecnico? perfilTecnico;
  final JogadorSkills? skills;
  final CartinhaJogador? cartinha;
}
