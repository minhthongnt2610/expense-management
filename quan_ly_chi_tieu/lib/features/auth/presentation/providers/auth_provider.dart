import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/firebase_service.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.read(firebaseAuthProvider),
    ref.read(firestoreProvider),
  ),
);

final loginUseCaseProvider = Provider<LoginUseCase>(
  (ref) => LoginUseCase(ref.read(authRepositoryProvider)),
);

final registerUseCaseProvider = Provider<RegisterUseCase>(
  (ref) => RegisterUseCase(ref.read(authRepositoryProvider)),
);

final logoutUseCaseProvider = Provider<LogoutUseCase>(
  (ref) => LogoutUseCase(ref.read(authRepositoryProvider)),
);

// ─── Auth State Stream ───────────────────────────────────────────

/// Streams the current user's UID. Emits null when logged out.
/// Used by GoRouter to guard routes.
final authStateProvider = StreamProvider<String?>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return repo.authStateChanges;
});

/// Synchronous access to current user UID (may be null).
final currentUserIdProvider = Provider<String?>((ref) {
  return ref.watch(authStateProvider).valueOrNull;
});

// ─── Auth Form State ─────────────────────────────────────────────

class AuthFormState {
  final String email;
  final String password;
  final String name;
  final bool isLoading;
  final String? error;

  const AuthFormState({
    this.email = '',
    this.password = '',
    this.name = '',
    this.isLoading = false,
    this.error,
  });

  AuthFormState copyWith({
    String? email,
    String? password,
    String? name,
    bool? isLoading,
    String? error,
  }) {
    return AuthFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// ─── Auth Notifier ───────────────────────────────────────────────

class AuthNotifier extends StateNotifier<AuthFormState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;

  AuthNotifier(this._loginUseCase, this._registerUseCase)
      : super(const AuthFormState());

  void updateEmail(String email) => state = state.copyWith(email: email);
  void updatePassword(String password) => state = state.copyWith(password: password);
  void updateName(String name) => state = state.copyWith(name: name);
  void clearError() => state = state.copyWith(error: null);

  Future<bool> login() async {
    if (state.email.isEmpty || state.password.isEmpty) {
      state = state.copyWith(error: 'Vui lòng nhập email và mật khẩu');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      await _loginUseCase(state.email.trim(), state.password);
      state = state.copyWith(isLoading: false);
      return true;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(isLoading: false, error: _mapFirebaseError(e.code));
      return false;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> register() async {
    if (state.name.isEmpty || state.email.isEmpty || state.password.isEmpty) {
      state = state.copyWith(error: 'Vui lòng điền đầy đủ thông tin');
      return false;
    }
    if (state.password.length < 6) {
      state = state.copyWith(error: 'Mật khẩu phải có ít nhất 6 ký tự');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      await _registerUseCase(state.email.trim(), state.password, state.name.trim());
      state = state.copyWith(isLoading: false);
      return true;
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(isLoading: false, error: _mapFirebaseError(e.code));
      return false;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  /// Map Firebase error codes to user-friendly Vietnamese messages.
  String _mapFirebaseError(String code) {
    return switch (code) {
      'user-not-found' => 'Tài khoản không tồn tại',
      'wrong-password' => 'Mật khẩu không đúng',
      'invalid-credential' => 'Email hoặc mật khẩu không đúng',
      'email-already-in-use' => 'Email đã được sử dụng',
      'weak-password' => 'Mật khẩu quá yếu',
      'invalid-email' => 'Email không hợp lệ',
      'too-many-requests' => 'Quá nhiều yêu cầu, vui lòng thử lại sau',
      _ => 'Có lỗi xảy ra ($code)',
    };
  }
}

final authNotifierProvider =
    StateNotifierProvider.autoDispose<AuthNotifier, AuthFormState>(
  (ref) => AuthNotifier(
    ref.read(loginUseCaseProvider),
    ref.read(registerUseCaseProvider),
  ),
);
