import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/user_profile_registration.dart';
import '../../domain/repositories/user_profile_repository.dart';
import '../datasources/data_connect_user_profile_data_source.dart';

class DataConnectUserProfileRepository implements UserProfileRepository {
  const DataConnectUserProfileRepository(this._dataSource);

  final DataConnectUserProfileDataSource _dataSource;

  @override
  Future<Result<void>> saveBasicProfile(UserProfileRegistration profile) async {
    try {
      await _dataSource.saveBasicProfile(
        nome: profile.nome.trim(),
        apelido: profile.apelido,
        email: profile.email.trim(),
        telefone: profile.telefone?.trim(),
        cidade: profile.cidade,
        posicaoPrincipal: profile.posicaoPrincipal,
        peDominante: profile.peDominante,
        nivelTecnicoInicial: profile.nivelTecnicoInicial,
        overall: profile.overall,
        nivelCarta: profile.nivelCarta,
      );
      return const Success(null);
    } catch (error) {
      return Error(
        Failure(
          message:
              'Conta criada, mas não foi possível salvar o perfil no banco.',
          exception: error,
        ),
      );
    }
  }
}
