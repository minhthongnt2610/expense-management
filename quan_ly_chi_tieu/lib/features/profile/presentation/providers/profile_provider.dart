import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasource/profile_firestore_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/update_profile_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

final profileFirestoreDatasourceProvider = Provider<ProfileFirestoreDatasource>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) throw StateError('User not authenticated');
  return ProfileFirestoreDatasource(
    ref.read(firestoreProvider),
    ref.read(firebaseStorageProvider),
    uid,
  );
});

final profileRepositoryProvider = Provider<ProfileRepositoryImpl>(
  (ref) => ProfileRepositoryImpl(
    ref.read(profileFirestoreDatasourceProvider),
    ref.read(firebaseAuthProvider),
  ),
);

final updateProfileUseCaseProvider = Provider<UpdateProfileUseCase>(
  (ref) => UpdateProfileUseCase(ref.read(profileRepositoryProvider)),
);

// ─── State ───────────────────────────────────────────────────────

class ProfileState {
  final UserEntity? user;
  final bool isLoading;
  final bool isSaving;
  final bool isUploadingAvatar;
  final String? error;

  const ProfileState({
    this.user,
    this.isLoading = false,
    this.isSaving = false,
    this.isUploadingAvatar = false,
    this.error,
  });

  ProfileState copyWith({
    UserEntity? user,
    bool? isLoading,
    bool? isSaving,
    bool? isUploadingAvatar,
    String? error,
  }) {
    return ProfileState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      error: error,
    );
  }
}

// ─── State Notifier ──────────────────────────────────────────────

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepositoryImpl _repository;
  final UpdateProfileUseCase _updateProfileUseCase;

  ProfileNotifier(this._repository, this._updateProfileUseCase)
      : super(const ProfileState(isLoading: true)) {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final user = await _repository.getProfile();
      state = ProfileState(user: user);
    } catch (e) {
      state = ProfileState(error: e.toString());
    }
  }

  void updateName(String name) {
    if (state.user == null) return;
    state = state.copyWith(user: state.user!.copyWith(name: name));
  }

  void updateBirthYear(int year) {
    if (state.user == null) return;
    state = state.copyWith(user: state.user!.copyWith(birthYear: year));
  }




  /// Upload avatar image to Firebase Storage.
  Future<void> uploadAvatar(File imageFile) async {
    state = state.copyWith(isUploadingAvatar: true, error: null);
    try {
      final url = await _repository.uploadAvatar(imageFile);
      state = state.copyWith(
        isUploadingAvatar: false,
        user: state.user?.copyWith(avatarUrl: url),
      );
    } catch (e) {
      state = state.copyWith(isUploadingAvatar: false, error: e.toString());
    }
  }

  Future<bool> saveProfile() async {
    if (state.user == null) return false;

    state = state.copyWith(isSaving: true, error: null);
    try {
      await _updateProfileUseCase(state.user!);
      state = state.copyWith(isSaving: false);
      return true;
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await _repository.logout();
  }
}

final profileProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>(
  (ref) => ProfileNotifier(
    ref.read(profileRepositoryProvider),
    ref.read(updateProfileUseCaseProvider),
  ),
);
