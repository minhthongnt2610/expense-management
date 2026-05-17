import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../../profile/domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// Firebase Auth implementation of [AuthRepository].
/// Also handles first-login setup (profile creation, category seeding).
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl(this._auth, this._firestore);

  @override
  Stream<String?> get authStateChanges =>
      _auth.authStateChanges().map((user) => user?.uid);

  @override
  String? get currentUserId => _auth.currentUser?.uid;

  @override
  Future<String> login(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user!.uid;
  }

  @override
  Future<String> register(String email, String password, String name) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = credential.user!.uid;

    // Update display name
    await credential.user!.updateDisplayName(name);

    // Create initial profile document
    final userDoc = _firestore.collection('users').doc(uid);
    await userDoc.set(UserEntity(
      id: uid,
      name: name,
      email: email,
      birthYear: 2000,
      memberSince: DateTime.now().year.toString(),
    ).toMap());

    // Seed default categories for new user
    await _seedDefaultCategories(uid);

    // Seed a default budget
    await _seedDefaultBudget(uid);

    return uid;
  }

  @override
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Seed 8 default expense categories for a new user.
  Future<void> _seedDefaultCategories(String uid) async {
    final categoriesCol = _firestore
        .collection('users')
        .doc(uid)
        .collection('categories');

    final defaults = [
      CategoryEntity(id: 'food', name: 'Ăn uống', icon: Icons.restaurant, color: AppColors.categoryFood, createdAt: DateTime.now()),
      CategoryEntity(id: 'services', name: 'Dịch vụ', icon: Icons.electrical_services, color: AppColors.categoryServices, createdAt: DateTime.now()),
      CategoryEntity(id: 'transport', name: 'Di chuyển', icon: Icons.directions_car, color: AppColors.categoryTransport, createdAt: DateTime.now()),
      CategoryEntity(id: 'rent', name: 'Nhà ở', icon: Icons.home, color: AppColors.categoryRent, createdAt: DateTime.now()),
      CategoryEntity(id: 'shopping', name: 'Mua sắm', icon: Icons.shopping_bag, color: AppColors.categoryShopping, createdAt: DateTime.now()),
      CategoryEntity(id: 'health', name: 'Sức khỏe', icon: Icons.local_hospital, color: AppColors.categoryHealth, createdAt: DateTime.now()),
      CategoryEntity(id: 'fun', name: 'Giải trí', icon: Icons.movie, color: AppColors.categoryFun, createdAt: DateTime.now()),
      CategoryEntity(id: 'other', name: 'Khác', icon: Icons.more_horiz, color: AppColors.categoryOther, createdAt: DateTime.now()),
    ];

    final batch = _firestore.batch();
    for (final cat in defaults) {
      batch.set(categoriesCol.doc(cat.id), cat.toMap());
    }
    await batch.commit();
  }

  /// Seed a default weekly budget for food.
  Future<void> _seedDefaultBudget(String uid) async {
    final now = DateTime.now();
    final budgetsCol = _firestore
        .collection('users')
        .doc(uid)
        .collection('budgets');

    await budgetsCol.doc('default').set({
      'name': 'Ngân sách ăn uống',
      'totalAmount': 1200000,
      'spentAmount': 0,
      'startDate': now.subtract(Duration(days: now.weekday - 1)).toIso8601String(),
      'endDate': now.add(Duration(days: 7 - now.weekday)).toIso8601String(),
    });
  }
}
