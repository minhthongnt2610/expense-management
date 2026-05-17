import 'transaction_entity.dart';
import 'budget_entity.dart';

/// Aggregated dashboard data for the home screen.
class DashboardEntity {
  final double totalBalance;
  final double totalIncome;
  final double totalExpense;
  final List<TransactionEntity> recentTransactions;
  final BudgetEntity? activeBudget;

  const DashboardEntity({
    required this.totalBalance,
    required this.totalIncome,
    required this.totalExpense,
    required this.recentTransactions,
    this.activeBudget,
  });
}
