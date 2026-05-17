import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../../core/services/firebase_service.dart';
import '../../domain/entities/user_entity.dart';

/// Firestore + Storage datasource for profile operations.
class ProfileFirestoreDatasource {
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final String _uid;

  ProfileFirestoreDatasource(this._firestore, this._storage, this._uid);

  FirestoreRefs get _refs => FirestoreRefs(_firestore, _uid);

  /// Fetch user profile from Firestore.
  Future<UserEntity> getProfile() async {
    final doc = await _refs.profileDoc.get();
    if (!doc.exists) {
      // Return a default profile if document doesn't exist yet
      return UserEntity(
        id: _uid,
        name: 'User',
        email: '',
        birthYear: 2000,
        memberSince: DateTime.now().year.toString(),
      );
    }
    return UserEntity.fromMap(_uid, doc.data() as Map<String, dynamic>);
  }

  /// Update user profile fields in Firestore.
  Future<void> updateProfile(UserEntity user) async {
    await _refs.profileDoc.set(user.toMap(), SetOptions(merge: true));
  }

  /// Upload avatar image to Firebase Storage and return download URL.
  Future<String> uploadAvatar(File imageFile) async {
    final ref = _storage.ref().child('avatars/$_uid.jpg');
    await ref.putFile(
      imageFile,
      SettableMetadata(contentType: 'image/jpeg'),
    );
    final url = await ref.getDownloadURL();

    // Save avatar URL to profile
    await _refs.profileDoc.update({'avatarUrl': url});

    return url;
  }
}
