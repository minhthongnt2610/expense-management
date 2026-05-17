import '../entities/user_entity.dart';
import '../repositories/profile_repository.dart';

/// Use case: Update user profile information.
class UpdateProfileUseCase {
  final ProfileRepository _repository;

  const UpdateProfileUseCase(this._repository);

  Future<void> call(UserEntity user) {
    return _repository.updateProfile(user);
  }
}
