import '../../../../core/data_connect/generated/bora.dart';
import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../../domain/entities/first_access_progress.dart';
import '../../domain/entities/perfil_esportivo.dart';
import '../../domain/entities/perfil_tecnico.dart';

class DataConnectFirstAccessMapper {
  const DataConnectFirstAccessMapper._();

  static FirstAccessProgress progress(ObterPrimeiroAcessoProgress progress) {
    return FirstAccessProgress(
      usuarioId: progress.usuarioId,
      status: _enumByName(
        OnboardingStatusEnum.values,
        progress.status,
        OnboardingStatusEnum.naoIniciado,
      ),
      startedAt: progress.startedAt.toDateTime(),
      completedAt: progress.completedAt?.toDateTime(),
    );
  }

  static PerfilEsportivo perfilEsportivo(ObterPrimeiroAcessoUsuario usuario) {
    return PerfilEsportivo(
      usuarioId: usuario.id,
      nomeExibicao: usuario.nome,
      apelido: _emptyToNull(usuario.apelido),
      fotoUrl: usuario.fotoUrl,
      cidade: _emptyToNull(usuario.cidade),
      posicaoPrincipal: _enumByName(
        PosicaoJogadorEnum.values,
        usuario.posicaoPrincipal,
        PosicaoJogadorEnum.atacante,
      ),
      peDominante: _enumByName(
        PeDominanteEnum.values,
        usuario.peDominante,
        PeDominanteEnum.direito,
      ),
      numeroCamisa: usuario.numeroCamisa,
    );
  }

  static PerfilTecnico perfilTecnico(ObterPrimeiroAcessoUsuario usuario) {
    return PerfilTecnico(
      usuarioId: usuario.id,
      nivelTecnico: _nivelTecnicoFromBase(usuario.nivelTecnicoInicial),
      tipoJogador: _enumByName(
        TipoJogadorEnum.values,
        usuario.tipoJogador,
        TipoJogadorEnum.avulso,
      ),
      estilosDeJogo: usuario.estilosDeJogo ?? const [],
    );
  }

  static JogadorSkills skills(ObterPrimeiroAcessoSkills skills) {
    return JogadorSkills(
      id: skills.id,
      usuarioId: skills.usuarioId,
      ritmo: skills.ritmo,
      finalizacao: skills.finalizacao,
      passe: skills.passe,
      drible: skills.drible,
      defesa: skills.defesa,
      fisico: skills.fisico,
      reflexo: skills.reflexo == 0 ? null : skills.reflexo,
      posicionamento: skills.posicionamento == 0 ? null : skills.posicionamento,
      saidaBola: skills.saidaBola == 0 ? null : skills.saidaBola,
      agilidade: skills.agilidade == 0 ? null : skills.agilidade,
      overall: skills.overall,
      nivelCarta: _nivelCarta(skills.nivelCarta),
    );
  }

  static CartinhaJogador cartinha(ObterPrimeiroAcessoCartinhas cartinha) {
    final skills = JogadorSkills(
      id: 'skills-${cartinha.usuarioId}',
      usuarioId: cartinha.usuarioId,
      ritmo: cartinha.ritmo,
      finalizacao: cartinha.finalizacao,
      passe: cartinha.passe,
      drible: cartinha.drible,
      defesa: cartinha.defesa,
      fisico: cartinha.fisico,
      reflexo: cartinha.reflexo == 0 ? null : cartinha.reflexo,
      posicionamento: cartinha.posicionamento == 0
          ? null
          : cartinha.posicionamento,
      saidaBola: cartinha.saidaBola == 0 ? null : cartinha.saidaBola,
      agilidade: cartinha.agilidade == 0 ? null : cartinha.agilidade,
      overall: cartinha.overall,
      nivelCarta: _nivelCarta(cartinha.nivelCarta),
    );

    return CartinhaJogador(
      usuarioId: cartinha.usuarioId,
      nome: cartinha.nome,
      apelido: cartinha.apelido,
      fotoUrl: cartinha.fotoUrl,
      posicao: _enumByName(
        PosicaoJogadorEnum.values,
        cartinha.posicao,
        PosicaoJogadorEnum.atacante,
      ),
      peDominante: _enumByName(
        PeDominanteEnum.values,
        cartinha.peDominante,
        PeDominanteEnum.direito,
      ),
      numeroCamisa: cartinha.numeroCamisa,
      skills: skills,
      jogos: cartinha.jogos,
      gols: cartinha.gols,
      assistencias: cartinha.assistencias,
      vitorias: cartinha.vitorias,
      notaMedia: cartinha.notaMedia,
      melhoresDaPartida: 0,
    );
  }

  static NivelTecnicoEnum _nivelTecnicoFromBase(int base) {
    return NivelTecnicoEnum.values.reduce((best, current) {
      final bestDistance = (best.baseSkill - base).abs();
      final currentDistance = (current.baseSkill - base).abs();
      return currentDistance < bestDistance ? current : best;
    });
  }

  static NivelCartaEnum _nivelCarta(String value) {
    return _enumByName(NivelCartaEnum.values, value, NivelCartaEnum.prata);
  }

  static T _enumByName<T extends Enum>(
    List<T> values,
    String value,
    T fallback,
  ) {
    final normalized = value.trim().toLowerCase();
    for (final item in values) {
      if (item.name.toLowerCase() == normalized) return item;
    }
    return fallback;
  }

  static String? _emptyToNull(String? value) {
    final clean = value?.trim();
    return clean == null || clean.isEmpty ? null : clean;
  }
}
