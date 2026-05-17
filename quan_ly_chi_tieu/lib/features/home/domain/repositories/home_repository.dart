import '../entities/dashboard_entity.dart';
import '../entities/transaction_entity.dart';

/// Abstract repository interface for home feature data.
/// Implemented in the data layer - follows Dependency Inversion Principle.
abstract class HomeRepository {
  /// Fetch aggregated dashboard data.
  Future<DashboardEntity> getDashboardData();

  /// Fetch all transactions.
  Future<List<TransactionEntity>> getTransactions();

  /// Add a new transaction.
  Future<void> addTransaction(TransactionEntity transaction);

  /// Delete a single transaction by ID.
  Future<void> deleteTransaction(String id);

  /// Delete multiple transactions by IDs.
  Future<void> deleteTransactions(List<String> ids);
}
