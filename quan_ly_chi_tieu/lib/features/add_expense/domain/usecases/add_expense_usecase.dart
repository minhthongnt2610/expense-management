import '../../../home/domain/entities/transaction_entity.dart';
import '../repositories/expense_repository.dart';

/// Use case: Add a new expense transaction.
class AddExpenseUseCase {
  final ExpenseRepository _repository;

  const AddExpenseUseCase(this._repository);

  Future<void> call(TransactionEntity transaction) {
    return _repository.addExpense(transaction);
  }
}
