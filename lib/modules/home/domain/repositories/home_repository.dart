import '../../../../core/errors/result.dart';
import '../entities/home_dashboard.dart';

abstract interface class HomeRepository {
  Future<Result<HomeDashboard>> loadDashboard();

  Future<Result<void>> confirmarPresenca(String partidaId);

  Future<Result<void>> cancelarPresenca(String partidaId);
}
