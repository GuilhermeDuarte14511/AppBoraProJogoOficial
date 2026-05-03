class RegisterState {
  const RegisterState({
    this.nomeCompleto = '',
    this.email = '',
    this.whatsapp = '',
    this.senha = '',
    this.confirmarSenha = '',
    this.aceitarTermos = false,
    this.isLoading = false,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.errorMessage,
  });

  final String nomeCompleto;
  final String email;
  final String whatsapp;
  final String senha;
  final String confirmarSenha;
  final bool aceitarTermos;
  final bool isLoading;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final String? errorMessage;

  RegisterState copyWith({
    String? nomeCompleto,
    String? email,
    String? whatsapp,
    String? senha,
    String? confirmarSenha,
    bool? aceitarTermos,
    bool? isLoading,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RegisterState(
      nomeCompleto: nomeCompleto ?? this.nomeCompleto,
      email: email ?? this.email,
      whatsapp: whatsapp ?? this.whatsapp,
      senha: senha ?? this.senha,
      confirmarSenha: confirmarSenha ?? this.confirmarSenha,
      aceitarTermos: aceitarTermos ?? this.aceitarTermos,
      isLoading: isLoading ?? this.isLoading,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
