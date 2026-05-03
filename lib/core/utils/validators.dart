class Validators {
  const Validators._();

  static String? required(String? value, {String message = 'Campo obrigatório'}) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? email(String? value) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;
    if (!value!.contains('@')) return 'Informe um e-mail válido';
    return null;
  }
}
