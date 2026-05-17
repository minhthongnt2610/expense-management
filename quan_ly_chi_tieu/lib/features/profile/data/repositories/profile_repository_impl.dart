import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasource/profile_firestore_datasource.dart';

/// Firestore + Firebase Auth backed profile repository.
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileFirestoreDatasource _datasource;
  final FirebaseAuth _auth;

  ProfileRepositoryImpl(this._datasource, this._auth);

  @override
  Future<UserEntity> getProfile() {
    return _datasource.getProfile();
  }

  @override
  Future<void> updateProfile(UserEntity user) {
    return _datasource.updateProfile(user);
  }

  @override
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Upload avatar image and return download URL.
  Future<String> uploadAvatar(File imageFile) {
    return _datasource.uploadAvatar(imageFile);
  }
}
