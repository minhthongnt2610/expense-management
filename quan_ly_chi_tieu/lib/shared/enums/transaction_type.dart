/// Transaction types for income and expense tracking.
enum TransactionType {
  income,
  expense;

  bool get isIncome => this == TransactionType.income;
  bool get isExpense => this == TransactionType.expense;

  String get label => switch (this) {
        TransactionType.income => 'Thu nhập',
        TransactionType.expense => 'Chi tiêu',
      };
}
