import '../repositories/auth_repository.dart';

/// Use case: Register a new account.
class RegisterUseCase {
  final AuthRepository _repository;
  const RegisterUseCase(this._repository);

  /// Returns user UID on success.
  Future<String> call(String email, String password, String name) {
    return _repository.register(email, password, name);
  }
}
