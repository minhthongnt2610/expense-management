import '../repositories/auth_repository.dart';

/// Use case: Login with email and password.
class LoginUseCase {
  final AuthRepository _repository;
  const LoginUseCase(this._repository);

  /// Returns user UID on success.
  Future<String> call(String email, String password) {
    return _repository.login(email, password);
  }
}
