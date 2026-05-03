import '../../../../core/errors/result.dart';
import '../entities/user_profile_registration.dart';

abstract interface class UserProfileRepository {
  Future<Result<void>> saveBasicProfile(UserProfileRegistration profile);
}
