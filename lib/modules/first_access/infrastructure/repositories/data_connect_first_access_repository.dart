import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../../cartinhas/domain/entities/cartinha_jogador.dart';
import '../../../cartinhas/domain/entities/jogador_skills.dart';
import '../../domain/entities/first_access_progress.dart';
import '../../domain/entities/perfil_esportivo.dart';
import '../../domain/entities/perfil_tecnico.dart';
import '../../domain/repositories/first_access_repository.dart';
import '../datasources/data_connect_first_access_data_source.dart';
import '../mappers/data_connect_first_access_mapper.dart';

class DataConnectFirstAccessRepository implements FirstAccessRepository {
  const DataConnectFirstAccessRepository({
    required DataConnectFirstAccessDataSource dataSource,
    required FirebaseAuth firebaseAuth,
  }) : _dataSource = dataSource,
       _firebaseAuth = firebaseAuth;

  final DataConnectFirstAccessDataSource _dataSource;
  final FirebaseAuth _firebaseAuth;

  @override
  Future<Result<bool>> hasSeenOnboarding() async {
    if (_currentUser == null) return const Success(false);

    try {
      final data = await _dataSource.obterPrimeiroAcesso();
      return Success(data.progress?.onboardingVisto ?? false);
    } catch (error) {
      return Error(_failure('Não foi possível carregar o onboarding.', error));
    }
  }

  @override
  Future<Result<void>> markOnboardingSeen() async {
    return const Success(null);
  }

  @override
  Future<Result<FirstAccessProgress>> getProgress(String usuarioId) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      final data = await _dataSource.obterPrimeiroAcesso();
      final progress = data.progress;
      if (progress != null) {
        return Success(DataConnectFirstAccessMapper.progress(progress));
      }

      await _dataSource.salvarProgresso(
        status: OnboardingStatusEnum.naoIniciado.name,
        onboardingVisto: false,
      );
      final updated = await _dataSource.obterPrimeiroAcesso();
      return Success(
        updated.progress == null
            ? FirstAccessProgress(
                usuarioId: usuarioId,
                status: OnboardingStatusEnum.naoIniciado,
                startedAt: DateTime.now(),
              )
            : DataConnectFirstAccessMapper.progress(updated.progress!),
      );
    } catch (error) {
      return Error(
        _failure('Não foi possível carregar o primeiro acesso.', error),
      );
    }
  }

  @override
  Future<Result<FirstAccessProgress>> updateStatus({
    required String usuarioId,
    required OnboardingStatusEnum status,
  }) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      await _dataSource.salvarProgresso(
        status: status.name,
        onboardingVisto: status == OnboardingStatusEnum.completo,
        completedAt: status == OnboardingStatusEnum.completo
            ? DateTime.now()
            : null,
      );
      return getProgress(usuarioId);
    } catch (error) {
      return Error(
        _failure('Não foi possível atualizar o primeiro acesso.', error),
      );
    }
  }

  @override
  Future<Result<void>> saveBasicProfile(PerfilEsportivo perfil) async {
    if (!_isCurrentUser(perfil.usuarioId)) return const Error(_authFailure);

    final user = _currentUser!;
    try {
      await _dataSource.salvarPerfilEsportivo(
        nome: perfil.nomeExibicao,
        apelido: perfil.apelido ?? '',
        email: user.email ?? '${user.uid}@borajogo.local',
        telefone: user.phoneNumber,
        fotoUrl: perfil.fotoUrl ?? user.photoURL,
        cidade: perfil.cidade ?? '',
        posicaoPrincipal: perfil.posicaoPrincipal.name,
        peDominante: perfil.peDominante.name,
        numeroCamisa: perfil.numeroCamisa,
        nivelTecnicoInicial: NivelTecnicoEnum.bom.baseSkill,
        tipoJogador: TipoJogadorEnum.avulso.name,
        overall: 70,
        nivelCarta: NivelCartaEnum.prata.name,
      );
      return const Success(null);
    } catch (error) {
      return Error(
        _failure('Não foi possível salvar seu perfil esportivo.', error),
      );
    }
  }

  @override
  Future<Result<void>> saveTechnicalProfile(PerfilTecnico perfil) async {
    if (!_isCurrentUser(perfil.usuarioId)) return const Error(_authFailure);

    try {
      await _dataSource.salvarPerfilTecnico(
        nivelTecnicoInicial: perfil.nivelTecnico.baseSkill,
        tipoJogador: perfil.tipoJogador.name,
        estilosDeJogo: perfil.estilosDeJogo,
      );
      return const Success(null);
    } catch (error) {
      return Error(
        _failure('Não foi possível salvar seu perfil técnico.', error),
      );
    }
  }

  @override
  Future<Result<void>> saveSkills(JogadorSkills skills) async {
    if (!_isCurrentUser(skills.usuarioId)) return const Error(_authFailure);

    try {
      await _dataSource.salvarSkills(
        id: skills.id,
        ritmo: skills.ritmo.value,
        finalizacao: skills.finalizacao.value,
        passe: skills.passe.value,
        drible: skills.drible.value,
        defesa: skills.defesa.value,
        fisico: skills.fisico.value,
        reflexo: skills.reflexo?.value ?? 0,
        posicionamento: skills.posicionamento?.value ?? 0,
        saidaBola: skills.saidaBola?.value ?? 0,
        agilidade: skills.agilidade?.value ?? 0,
        overall: skills.overall.value,
        nivelCarta: skills.nivelCarta.name,
      );
      return const Success(null);
    } catch (error) {
      return Error(_failure('Não foi possível salvar suas skills.', error));
    }
  }

  @override
  Future<Result<void>> savePlayerCard(CartinhaJogador cartinha) async {
    if (!_isCurrentUser(cartinha.usuarioId)) return const Error(_authFailure);

    try {
      final skills = cartinha.skills;
      await _dataSource.salvarCartinha(
        id: 'cartinha-${cartinha.usuarioId}',
        nome: cartinha.nome,
        apelido: cartinha.apelido,
        fotoUrl: cartinha.fotoUrl,
        posicao: cartinha.posicao.name,
        peDominante: (cartinha.peDominante ?? PeDominanteEnum.direito).name,
        numeroCamisa: cartinha.numeroCamisa,
        overall: cartinha.overall.value,
        nivelCarta: cartinha.nivelCarta.name,
        ritmo: skills.ritmo.value,
        finalizacao: skills.finalizacao.value,
        passe: skills.passe.value,
        drible: skills.drible.value,
        defesa: skills.defesa.value,
        fisico: skills.fisico.value,
        reflexo: skills.reflexo?.value ?? 0,
        posicionamento: skills.posicionamento?.value ?? 0,
        saidaBola: skills.saidaBola?.value ?? 0,
        agilidade: skills.agilidade?.value ?? 0,
        jogos: cartinha.jogos,
        gols: cartinha.gols,
        assistencias: cartinha.assistencias,
        vitorias: cartinha.vitorias,
        notaMedia: cartinha.notaMedia,
      );
      return const Success(null);
    } catch (error) {
      return Error(_failure('Não foi possível gerar sua cartinha.', error));
    }
  }

  @override
  Future<Result<PerfilEsportivo?>> getBasicProfile(String usuarioId) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      final usuario = (await _dataSource.obterPrimeiroAcesso()).usuario;
      if (usuario == null) return const Success(null);
      return Success(DataConnectFirstAccessMapper.perfilEsportivo(usuario));
    } catch (error) {
      return Error(_failure('Não foi possível carregar seu perfil.', error));
    }
  }

  @override
  Future<Result<PerfilTecnico?>> getTechnicalProfile(String usuarioId) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      final usuario = (await _dataSource.obterPrimeiroAcesso()).usuario;
      if (usuario == null) return const Success(null);
      return Success(DataConnectFirstAccessMapper.perfilTecnico(usuario));
    } catch (error) {
      return Error(
        _failure('Não foi possível carregar seu perfil técnico.', error),
      );
    }
  }

  @override
  Future<Result<JogadorSkills?>> getSkills(String usuarioId) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      final skills = (await _dataSource.obterPrimeiroAcesso()).skills;
      if (skills.isEmpty) return const Success(null);
      return Success(DataConnectFirstAccessMapper.skills(skills.first));
    } catch (error) {
      return Error(_failure('Não foi possível carregar suas skills.', error));
    }
  }

  @override
  Future<Result<CartinhaJogador?>> getPlayerCard(String usuarioId) async {
    if (!_isCurrentUser(usuarioId)) return const Error(_authFailure);

    try {
      final cartinhas = (await _dataSource.obterPrimeiroAcesso()).cartinhas;
      if (cartinhas.isEmpty) return const Success(null);
      return Success(DataConnectFirstAccessMapper.cartinha(cartinhas.first));
    } catch (error) {
      return Error(_failure('Não foi possível carregar sua cartinha.', error));
    }
  }

  bool _isCurrentUser(String usuarioId) => _currentUser?.uid == usuarioId;

  User? get _currentUser => _firebaseAuth.currentUser;

  Failure _failure(String message, Object error) {
    return Failure(message: message, exception: error);
  }

  static const _authFailure = Failure(
    message: 'Entre novamente para continuar.',
  );
}
