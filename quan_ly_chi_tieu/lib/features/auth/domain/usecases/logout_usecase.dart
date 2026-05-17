import '../repositories/auth_repository.dart';

/// Use case: Logout current user.
class LogoutUseCase {
  final AuthRepository _repository;
  const LogoutUseCase(this._repository);

  Future<void> call() => _repository.logout();
}
