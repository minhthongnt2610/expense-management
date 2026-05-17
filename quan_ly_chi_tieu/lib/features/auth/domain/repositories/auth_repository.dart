/// Abstract repository for authentication operations.
abstract class AuthRepository {
  /// Stream of auth state changes. Emits null when logged out.
  Stream<String?> get authStateChanges;

  /// Get current user UID, null if not authenticated.
  String? get currentUserId;

  /// Sign in with email and password.
  Future<String> login(String email, String password);

  /// Create account with email, password, and display name.
  Future<String> register(String email, String password, String name);

  /// Sign out.
  Future<void> logout();
}
