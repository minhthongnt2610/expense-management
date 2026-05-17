import '../entities/category_analytics_entity.dart';
import '../repositories/insights_repository.dart';

/// Use case: Fetch expense analytics grouped by category.
class GetExpenseAnalyticsUseCase {
  final InsightsRepository _repository;

  const GetExpenseAnalyticsUseCase(this._repository);

  Future<ExpenseAnalyticsEntity> call() {
    return _repository.getExpenseAnalytics();
  }
}
