import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/data_connect_config.dart';
import '../domain/entities/auth_user.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/user_profile_repository.dart';
import '../domain/usecases/auth_usecases.dart';
import '../infrastructure/datasources/data_connect_user_profile_data_source.dart';
import '../infrastructure/datasources/firebase_auth_data_source.dart';
import '../infrastructure/repositories/data_connect_user_profile_repository.dart';
import '../infrastructure/repositories/firebase_auth_repository.dart';

const _googleWebClientId =
    '15067264258-8ga0dol2nbbtpg3ut2nfa41utj6o68q0.apps.googleusercontent.com';

final firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

final firebaseAuthDataSourceProvider = Provider<FirebaseAuthDataSource>((ref) {
  return FirebaseAuthDataSource(
    ref.watch(firebaseAuthProvider),
    googleServerClientId: _googleWebClientId,
  );
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FirebaseAuthRepository(ref.watch(firebaseAuthDataSourceProvider));
});

final dataConnectUserProfileDataSourceProvider =
    Provider<DataConnectUserProfileDataSource>((ref) {
      return DataConnectUserProfileDataSource(
        DataConnectConfig.boraDataConnect,
      );
    });

final userProfileRepositoryProvider = Provider<UserProfileRepository>((ref) {
  return DataConnectUserProfileRepository(
    ref.watch(dataConnectUserProfileDataSourceProvider),
  );
});

final authStateChangesProvider = StreamProvider<AuthUser?>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
});

final loginUseCaseProvider = Provider<LoginUseCase>(
  (ref) => LoginUseCase(ref.watch(authRepositoryProvider)),
);

final loginWithGoogleUseCaseProvider = Provider<LoginWithGoogleUseCase>(
  (ref) => LoginWithGoogleUseCase(ref.watch(authRepositoryProvider)),
);

final registerUseCaseProvider = Provider<RegisterUseCase>(
  (ref) => RegisterUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(userProfileRepositoryProvider),
  ),
);

final forgotPasswordUseCaseProvider = Provider<ForgotPasswordUseCase>(
  (ref) => ForgotPasswordUseCase(ref.watch(authRepositoryProvider)),
);

final logoutUseCaseProvider = Provider<LogoutUseCase>(
  (ref) => LogoutUseCase(ref.watch(authRepositoryProvider)),
);

final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>(
  (ref) => GetCurrentUserUseCase(ref.watch(authRepositoryProvider)),
);

final observeAuthStateUseCaseProvider = Provider<ObserveAuthStateUseCase>(
  (ref) => ObserveAuthStateUseCase(ref.watch(authRepositoryProvider)),
);
