import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

/// Use case: Save a new or updated category.
class SaveCategoryUseCase {
  final CategoryRepository _repository;

  const SaveCategoryUseCase(this._repository);

  Future<void> call(CategoryEntity category) {
    return _repository.saveCategory(category);
  }
}
