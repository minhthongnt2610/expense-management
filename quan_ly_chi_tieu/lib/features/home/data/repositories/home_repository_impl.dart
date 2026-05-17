import '../../../../shared/enums/transaction_type.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasource/home_firestore_datasource.dart';

/// Firestore-backed implementation of [HomeRepository].
/// Reads from and writes to the authenticated user's Firestore collections.
class HomeRepositoryImpl implements HomeRepository {
  final HomeFirestoreDatasource _datasource;

  HomeRepositoryImpl(this._datasource);

  @override
  Future<DashboardEntity> getDashboardData() async {
    final transactions = await getTransactions();

    final totalIncome = transactions
        .where((t) => t.type == TransactionType.income)
        .fold<double>(0, (sum, t) => sum + t.amount);

    final totalExpense = transactions
        .where((t) => t.type == TransactionType.expense)
        .fold<double>(0, (sum, t) => sum + t.amount);

    final activeBudget = await _datasource.getActiveBudget();

    return DashboardEntity(
      totalBalance: totalIncome - totalExpense,
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      recentTransactions: transactions.take(5).toList(),
      activeBudget: activeBudget,
    );
  }

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    return _datasource.getTransactions();
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) async {
    await _datasource.addTransaction(transaction);
  }

  @override
  Future<void> deleteTransaction(String id) async {
    await _datasource.deleteTransaction(id);
  }

  @override
  Future<void> deleteTransactions(List<String> ids) async {
    await _datasource.deleteTransactions(ids);
  }
}
