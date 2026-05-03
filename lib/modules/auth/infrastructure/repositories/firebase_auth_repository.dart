import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_data_source.dart';
import '../models/auth_user_model.dart';

class FirebaseAuthRepository implements AuthRepository {
  const FirebaseAuthRepository(this._dataSource);

  final FirebaseAuthDataSource _dataSource;

  @override
  Stream<AuthUser?> authStateChanges() {
    return _dataSource.authStateChanges().map(
      (user) => user == null ? null : AuthUserModel.fromFirebase(user),
    );
  }

  @override
  AuthUser? get currentUser {
    final user = _dataSource.currentUser;
    return user == null ? null : AuthUserModel.fromFirebase(user);
  }

  @override
  Future<Result<AuthUser>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Success(AuthUserModel.fromFirebase(user));
    } on FirebaseAuthException catch (error) {
      return Error(_mapFirebaseAuthException(error));
    } catch (error) {
      return Error(
        Failure(message: 'Não foi possível entrar agora.', exception: error),
      );
    }
  }

  @override
  Future<Result<AuthUser>> loginWithGoogle() async {
    try {
      final user = await _dataSource.signInWithGoogle();
      return Success(AuthUserModel.fromFirebase(user));
    } on GoogleSignInException catch (error) {
      return Error(_mapGoogleSignInException(error));
    } on FirebaseAuthException catch (error) {
      return Error(_mapFirebaseAuthException(error));
    } catch (error) {
      return Error(
        Failure(
          message: 'Não foi possível entrar com Google agora.',
          exception: error,
        ),
      );
    }
  }

  @override
  Future<Result<AuthUser>> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _dataSource.createUserWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );
      return Success(AuthUserModel.fromFirebase(user));
    } on FirebaseAuthException catch (error) {
      return Error(_mapFirebaseAuthException(error));
    } catch (error) {
      return Error(
        Failure(
          message: 'Não foi possível criar sua conta agora.',
          exception: error,
        ),
      );
    }
  }

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) async {
    try {
      await _dataSource.sendPasswordResetEmail(email);
      return const Success(null);
    } on FirebaseAuthException catch (error) {
      return Error(_mapFirebaseAuthException(error));
    } catch (error) {
      return Error(
        Failure(
          message: 'Não foi possível enviar o e-mail de recuperação.',
          exception: error,
        ),
      );
    }
  }

  @override
  Future<Result<void>> logout() async {
    try {
      await _dataSource.signOut();
      return const Success(null);
    } catch (error) {
      return Error(
        Failure(message: 'Não foi possível sair agora.', exception: error),
      );
    }
  }

  Failure _mapFirebaseAuthException(FirebaseAuthException error) {
    final message = switch (error.code) {
      'invalid-email' => 'Digite um e-mail válido.',
      'user-disabled' => 'Esta conta foi desativada.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'E-mail ou senha inválidos.',
      'email-already-in-use' => 'Este e-mail já está em uso.',
      'weak-password' => 'Use uma senha mais forte.',
      'operation-not-allowed' =>
        'Login por e-mail ainda não está habilitado no Firebase.',
      'account-exists-with-different-credential' =>
        'Este e-mail já está vinculado a outro método de login.',
      'missing-google-id-token' =>
        'Não foi possível validar sua conta Google agora.',
      'network-request-failed' => 'Sem conexão com a internet.',
      _ => 'Não foi possível autenticar agora.',
    };

    return Failure(message: message, code: error.code, exception: error);
  }

  Failure _mapGoogleSignInException(GoogleSignInException error) {
    final message = switch (error.code) {
      GoogleSignInExceptionCode.canceled => 'Login com Google cancelado.',
      GoogleSignInExceptionCode.clientConfigurationError =>
        'Configuração do Google Sign-In incompleta. Confira SHA-1/SHA-256 e google-services.json.',
      GoogleSignInExceptionCode.providerConfigurationError =>
        'Google Sign-In indisponível neste dispositivo.',
      GoogleSignInExceptionCode.uiUnavailable =>
        'Não foi possível abrir a janela de login do Google.',
      GoogleSignInExceptionCode.interrupted =>
        'Login com Google interrompido. Tente novamente.',
      _ => 'Não foi possível entrar com Google agora.',
    };

    return Failure(message: message, code: error.code.name, exception: error);
  }
}
