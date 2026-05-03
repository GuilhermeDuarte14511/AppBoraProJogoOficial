class Failure {
  const Failure({
    required this.message,
    this.code,
    this.exception,
  });

  final String message;
  final String? code;
  final Object? exception;

  @override
  String toString() => 'Failure(code: $code, message: $message)';
}
