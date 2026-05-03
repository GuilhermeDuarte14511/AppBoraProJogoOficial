sealed class AppError {
  const AppError(this.message);

  final String message;
}

class ValidationError extends AppError {
  const ValidationError(super.message);
}

class UnauthorizedError extends AppError {
  const UnauthorizedError(super.message);
}

class NotFoundError extends AppError {
  const NotFoundError(super.message);
}

class UnexpectedError extends AppError {
  const UnexpectedError(super.message);
}
