import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Centralized Firebase instance providers.
/// All Firebase access goes through these providers for testability and DI.

// ─── Firebase Auth ───────────────────────────────────────────────
final firebaseAuthProvider = Provider<FirebaseAuth>(
  (ref) => FirebaseAuth.instance,
);

// ─── Cloud Firestore ─────────────────────────────────────────────
final firestoreProvider = Provider<FirebaseFirestore>(
  (ref) => FirebaseFirestore.instance,
);

// ─── Firebase Storage ────────────────────────────────────────────
final firebaseStorageProvider = Provider<FirebaseStorage>(
  (ref) => FirebaseStorage.instance,
);

/// Helper to get user-scoped document/collection references.
/// All user data lives under `users/{uid}/`.
class FirestoreRefs {
  final FirebaseFirestore _firestore;
  final String uid;

  const FirestoreRefs(this._firestore, this.uid);

  /// Root user document: users/{uid}
  DocumentReference get userDoc => _firestore.collection('users').doc(uid);

  /// Profile document: users/{uid} (stored as fields on root doc)
  DocumentReference get profileDoc => userDoc;

  /// Transactions collection: users/{uid}/transactions
  CollectionReference get transactionsCol => userDoc.collection('transactions');

  /// Categories collection: users/{uid}/categories
  CollectionReference get categoriesCol => userDoc.collection('categories');

  /// Budgets collection: users/{uid}/budgets
  CollectionReference get budgetsCol => userDoc.collection('budgets');
}
