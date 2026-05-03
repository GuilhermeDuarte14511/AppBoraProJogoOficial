import '../../../../core/errors/result.dart';
import '../entities/home_dashboard.dart';
import '../repositories/home_repository.dart';

class LoadHomeDashboardUseCase {
  const LoadHomeDashboardUseCase(this._repository);

  final HomeRepository _repository;

  Future<Result<HomeDashboard>> call() => _repository.loadDashboard();
}

class ConfirmHomePresenceUseCase {
  const ConfirmHomePresenceUseCase(this._repository);

  final HomeRepository _repository;

  Future<Result<void>> call(String partidaId) {
    return _repository.confirmarPresenca(partidaId);
  }
}

class CancelHomePresenceUseCase {
  const CancelHomePresenceUseCase(this._repository);

  final HomeRepository _repository;

  Future<Result<void>> call(String partidaId) {
    return _repository.cancelarPresenca(partidaId);
  }
}
