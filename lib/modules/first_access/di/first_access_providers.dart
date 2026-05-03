import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/data_connect_config.dart';
import '../../auth/di/auth_providers.dart';
import '../domain/repositories/first_access_repository.dart';
import '../domain/usecases/first_access_usecases.dart';
import '../infrastructure/datasources/data_connect_first_access_data_source.dart';
import '../infrastructure/repositories/data_connect_first_access_repository.dart';

final firstAccessDataSourceProvider =
    Provider<DataConnectFirstAccessDataSource>(
      (ref) =>
          DataConnectFirstAccessDataSource(DataConnectConfig.boraDataConnect),
    );

final firstAccessRepositoryProvider = Provider<FirstAccessRepository>((ref) {
  return DataConnectFirstAccessRepository(
    dataSource: ref.watch(firstAccessDataSourceProvider),
    firebaseAuth: ref.watch(firebaseAuthProvider),
  );
});

final getFirstAccessProgressUseCaseProvider =
    Provider<GetFirstAccessProgressUseCase>(
      (ref) => GetFirstAccessProgressUseCase(
        ref.watch(firstAccessRepositoryProvider),
      ),
    );

final hasSeenFirstAccessOnboardingUseCaseProvider =
    Provider<HasSeenFirstAccessOnboardingUseCase>(
      (ref) => HasSeenFirstAccessOnboardingUseCase(
        ref.watch(firstAccessRepositoryProvider),
      ),
    );

final updateFirstAccessStatusUseCaseProvider =
    Provider<UpdateFirstAccessStatusUseCase>(
      (ref) => UpdateFirstAccessStatusUseCase(
        ref.watch(firstAccessRepositoryProvider),
      ),
    );

final getFirstAccessSnapshotUseCaseProvider =
    Provider<GetFirstAccessSnapshotUseCase>(
      (ref) => GetFirstAccessSnapshotUseCase(
        ref.watch(firstAccessRepositoryProvider),
      ),
    );

final saveBasicSportsProfileUseCaseProvider =
    Provider<SaveBasicSportsProfileUseCase>(
      (ref) => SaveBasicSportsProfileUseCase(
        ref.watch(firstAccessRepositoryProvider),
      ),
    );

final saveTechnicalProfileUseCaseProvider =
    Provider<SaveTechnicalProfileUseCase>(
      (ref) =>
          SaveTechnicalProfileUseCase(ref.watch(firstAccessRepositoryProvider)),
    );

final savePlayerSkillsUseCaseProvider = Provider<SavePlayerSkillsUseCase>(
  (ref) => SavePlayerSkillsUseCase(ref.watch(firstAccessRepositoryProvider)),
);

final generatePlayerCardUseCaseProvider = Provider<GeneratePlayerCardUseCase>(
  (ref) => GeneratePlayerCardUseCase(ref.watch(firstAccessRepositoryProvider)),
);

final completeFirstAccessUseCaseProvider = Provider<CompleteFirstAccessUseCase>(
  (ref) => CompleteFirstAccessUseCase(ref.watch(firstAccessRepositoryProvider)),
);
