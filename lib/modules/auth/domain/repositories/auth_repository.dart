import '../../../../core/errors/result.dart';
import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  Stream<AuthUser?> authStateChanges();

  AuthUser? get currentUser;

  Future<Result<AuthUser>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Result<AuthUser>> loginWithGoogle();

  Future<Result<AuthUser>> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Result<void>> sendPasswordResetEmail(String email);

  Future<Result<void>> logout();
}
