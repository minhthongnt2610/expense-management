import '../entities/user_entity.dart';

/// Abstract repository for profile operations.
abstract class ProfileRepository {
  Future<UserEntity> getProfile();
  Future<void> updateProfile(UserEntity user);
  Future<void> logout();
}
