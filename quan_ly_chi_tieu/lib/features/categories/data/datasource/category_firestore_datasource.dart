import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../categories/domain/entities/category_entity.dart';

/// Firestore datasource for category CRUD operations.
class CategoryFirestoreDatasource {
  final FirebaseFirestore _firestore;
  final String _uid;

  CategoryFirestoreDatasource(this._firestore, this._uid);

  FirestoreRefs get _refs => FirestoreRefs(_firestore, _uid);

  /// Fetch all categories for the current user.
  Future<List<CategoryEntity>> getCategories() async {
    final snapshot = await _refs.categoriesCol
        .orderBy('createdAt')
        .get();

    return snapshot.docs.map((doc) {
      return CategoryEntity.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();
  }

  /// Save (create or update) a category.
  Future<void> saveCategory(CategoryEntity category) async {
    await _refs.categoriesCol.doc(category.id).set(category.toMap());
  }

  /// Delete a category by ID.
  Future<void> deleteCategory(String id) async {
    await _refs.categoriesCol.doc(id).delete();
  }
}
