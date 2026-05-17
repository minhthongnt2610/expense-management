import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasource/category_firestore_datasource.dart';

/// Firestore-backed implementation of [CategoryRepository].
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryFirestoreDatasource _datasource;

  CategoryRepositoryImpl(this._datasource);

  @override
  Future<List<CategoryEntity>> getCategories() {
    return _datasource.getCategories();
  }

  @override
  Future<void> saveCategory(CategoryEntity category) {
    return _datasource.saveCategory(category);
  }

  @override
  Future<void> deleteCategory(String id) {
    return _datasource.deleteCategory(id);
  }
}
