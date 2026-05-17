import '../entities/category_entity.dart';

/// Abstract repository for category CRUD operations.
abstract class CategoryRepository {
  Future<List<CategoryEntity>> getCategories();
  Future<void> saveCategory(CategoryEntity category);
  Future<void> deleteCategory(String id);
}
