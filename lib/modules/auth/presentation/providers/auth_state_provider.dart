import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../di/auth_providers.dart';

class AppSession {
  const AppSession({
    required this.isAuthenticated,
    required this.hasCompleteProfile,
    required this.hasSkills,
  });

  final bool isAuthenticated;
  final bool hasCompleteProfile;
  final bool hasSkills;
}

final appSessionProvider = Provider<AppSession>((ref) {
  final authState = ref.watch(authStateChangesProvider);
  final currentUser =
      authState.asData?.value ??
      ref.watch(getCurrentUserUseCaseProvider).call();

  return AppSession(
    isAuthenticated: currentUser != null,
    hasCompleteProfile: true,
    hasSkills: true,
  );
});
