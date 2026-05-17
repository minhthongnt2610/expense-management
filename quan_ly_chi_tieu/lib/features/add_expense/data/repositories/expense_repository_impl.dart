import '../../../home/domain/entities/transaction_entity.dart';
import '../../../home/domain/repositories/home_repository.dart';
import '../../domain/repositories/expense_repository.dart';

/// Expense repository delegates to home repository for data persistence.
class ExpenseRepositoryImpl implements ExpenseRepository {
  final HomeRepository _homeRepository;

  ExpenseRepositoryImpl(this._homeRepository);

  @override
  Future<void> addExpense(TransactionEntity transaction) {
    return _homeRepository.addTransaction(transaction);
  }
}
