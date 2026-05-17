import '../entities/category_analytics_entity.dart';

/// Abstract repository for insights data.
abstract class InsightsRepository {
  Future<ExpenseAnalyticsEntity> getExpenseAnalytics();
}
