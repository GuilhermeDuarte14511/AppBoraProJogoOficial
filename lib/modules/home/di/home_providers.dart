import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/data_connect_config.dart';
import '../../auth/di/auth_providers.dart';
import '../domain/repositories/home_repository.dart';
import '../domain/usecases/home_usecases.dart';
import '../infrastructure/datasources/data_connect_home_data_source.dart';
import '../infrastructure/repositories/data_connect_home_repository.dart';

final dataConnectHomeDataSourceProvider = Provider<DataConnectHomeDataSource>((
  ref,
) {
  return DataConnectHomeDataSource(DataConnectConfig.boraDataConnect);
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return DataConnectHomeRepository(
    dataSource: ref.watch(dataConnectHomeDataSourceProvider),
    authRepository: ref.watch(authRepositoryProvider),
  );
});

final loadHomeDashboardUseCaseProvider = Provider<LoadHomeDashboardUseCase>((
  ref,
) {
  return LoadHomeDashboardUseCase(ref.watch(homeRepositoryProvider));
});

final confirmHomePresenceUseCaseProvider = Provider<ConfirmHomePresenceUseCase>(
  (ref) {
    return ConfirmHomePresenceUseCase(ref.watch(homeRepositoryProvider));
  },
);

final cancelHomePresenceUseCaseProvider = Provider<CancelHomePresenceUseCase>((
  ref,
) {
  return CancelHomePresenceUseCase(ref.watch(homeRepositoryProvider));
});
