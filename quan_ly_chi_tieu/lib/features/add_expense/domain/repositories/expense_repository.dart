import '../../../home/domain/entities/transaction_entity.dart';

/// Abstract repository for expense operations.
abstract class ExpenseRepository {
  Future<void> addExpense(TransactionEntity transaction);
}
