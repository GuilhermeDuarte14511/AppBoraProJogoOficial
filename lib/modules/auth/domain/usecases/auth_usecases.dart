import '../../../../core/errors/result.dart';
import '../entities/auth_user.dart';
import '../entities/user_profile_registration.dart';
import '../repositories/auth_repository.dart';
import '../repositories/user_profile_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser>> call({
    required String email,
    required String password,
  }) {
    return _repository.loginWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }
}

class LoginWithGoogleUseCase {
  const LoginWithGoogleUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser>> call() => _repository.loginWithGoogle();
}

class RegisterUseCase {
  const RegisterUseCase(this._authRepository, this._profileRepository);

  final AuthRepository _authRepository;
  final UserProfileRepository _profileRepository;

  Future<Result<AuthUser>> call({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final authResult = await _authRepository.registerWithEmailAndPassword(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );

    if (authResult case Error<AuthUser>()) return authResult;

    final profileResult = await _profileRepository.saveBasicProfile(
      UserProfileRegistration(nome: name, email: email, telefone: phone),
    );

    if (profileResult case Error(failure: final failure)) {
      return Error(failure);
    }

    return authResult;
  }
}

class LogoutUseCase {
  const LogoutUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call() => _repository.logout();
}

class ForgotPasswordUseCase {
  const ForgotPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(String email) =>
      _repository.sendPasswordResetEmail(email.trim());
}

class GetCurrentUserUseCase {
  const GetCurrentUserUseCase(this._repository);

  final AuthRepository _repository;

  AuthUser? call() => _repository.currentUser;
}

class ObserveAuthStateUseCase {
  const ObserveAuthStateUseCase(this._repository);

  final AuthRepository _repository;

  Stream<AuthUser?> call() => _repository.authStateChanges();
}
