import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../di/auth_providers.dart';
import '../../../first_access/presentation/providers/first_access_controller.dart';
import 'register_state.dart';

final registerControllerProvider =
    NotifierProvider<RegisterController, RegisterState>(RegisterController.new);

class RegisterController extends Notifier<RegisterState> {
  @override
  RegisterState build() => const RegisterState();

  void updateNomeCompleto(String value) =>
      state = state.copyWith(nomeCompleto: value, clearError: true);

  void updateEmail(String value) =>
      state = state.copyWith(email: value, clearError: true);

  void updateWhatsapp(String value) =>
      state = state.copyWith(whatsapp: value, clearError: true);

  void updateSenha(String value) =>
      state = state.copyWith(senha: value, clearError: true);

  void updateConfirmarSenha(String value) =>
      state = state.copyWith(confirmarSenha: value, clearError: true);

  void toggleAceitarTermos() => state = state.copyWith(
    aceitarTermos: !state.aceitarTermos,
    clearError: true,
  );

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
      clearError: true,
    );
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
      clearError: true,
    );
  }

  Future<bool> register() async {
    final error = _validate();
    if (error != null) {
      state = state.copyWith(errorMessage: error);
      return false;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    final result = await ref
        .read(registerUseCaseProvider)
        .call(
          name: state.nomeCompleto,
          email: state.email,
          password: state.senha,
          phone: state.whatsapp,
        );
    state = state.copyWith(isLoading: false);

    if (result case Error(failure: final failure)) {
      state = state.copyWith(errorMessage: failure.message);
      return false;
    }

    await ref.read(firstAccessControllerProvider.notifier).markAccountCreated();
    return true;
  }

  void goToLogin() {}

  String? _validate() {
    final email = state.email.trim();
    if (state.nomeCompleto.trim().isEmpty) return 'Informe seu nome completo.';
    if (email.isEmpty) return 'Informe seu e-mail.';
    if (!email.contains('@') || !email.contains('.')) {
      return 'Digite um e-mail válido.';
    }
    if (state.whatsapp.trim().isEmpty) {
      return 'Informe seu WhatsApp ou celular.';
    }
    if (state.senha.isEmpty) return 'Crie uma senha.';
    if (state.senha.length < 6) return 'Use pelo menos 6 caracteres na senha.';
    if (state.confirmarSenha.isEmpty) return 'Confirme sua senha.';
    if (state.confirmarSenha != state.senha) return 'As senhas não conferem.';
    if (!state.aceitarTermos) return 'Aceite os termos para continuar.';
    return null;
  }
}
