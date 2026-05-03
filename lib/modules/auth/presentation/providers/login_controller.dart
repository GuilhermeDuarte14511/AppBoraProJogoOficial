import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../di/auth_providers.dart';
import 'login_state.dart';

final loginControllerProvider = NotifierProvider<LoginController, LoginState>(
  LoginController.new,
);

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  void updateEmail(String value) =>
      state = state.copyWith(email: value, clearError: true);

  void updatePassword(String value) =>
      state = state.copyWith(password: value, clearError: true);

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
      clearError: true,
    );
  }

  Future<bool> login() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(loginUseCaseProvider)
        .call(email: state.email, password: state.password);
    state = state.copyWith(isLoading: false);

    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }

    return true;
  }

  Future<bool> loginWithGoogle() async {
    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref.read(loginWithGoogleUseCaseProvider).call();
    state = state.copyWith(isLoading: false);

    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }

    return true;
  }

  Future<bool> loginWithApple() async => _mockSocialLogin();

  Future<bool> forgotPassword() async {
    final email = state.email.trim();
    if (email.isEmpty || !email.contains('@') || !email.contains('.')) {
      state = state.copyWith(
        errorMessage: 'Informe um e-mail válido para recuperar a senha.',
      );
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref.read(forgotPasswordUseCaseProvider).call(email);
    state = state.copyWith(isLoading: false);

    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }

    state = state.copyWith(
      errorMessage: 'Enviamos as instruções para seu e-mail.',
    );
    return true;
  }

  void goToRegister() {}

  Future<bool> _mockSocialLogin() async {
    state = state.copyWith(
      errorMessage:
          'Login social real será habilitado após configurar os provedores no Firebase.',
    );
    return false;
  }

  String? _validate() {
    final email = state.email.trim();
    if (email.isEmpty) return 'Informe seu e-mail para entrar.';
    if (!email.contains('@') || !email.contains('.')) {
      return 'Digite um e-mail válido.';
    }
    if (state.password.isEmpty) return 'Informe sua senha.';
    return null;
  }
}
