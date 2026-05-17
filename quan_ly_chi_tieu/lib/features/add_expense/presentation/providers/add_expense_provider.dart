import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/services/exchange_rate_service.dart';
import '../../../../shared/enums/currency_type.dart';
import '../../../../shared/enums/transaction_type.dart';
import '../../../home/domain/entities/transaction_entity.dart';
import '../../../home/presentation/providers/home_provider.dart';
import '../../data/repositories/expense_repository_impl.dart';
import '../../domain/repositories/expense_repository.dart';
import '../../domain/usecases/add_expense_usecase.dart';

// ─── Dependency Providers ────────────────────────────────────────

final expenseRepositoryProvider = Provider<ExpenseRepository>(
  (ref) => ExpenseRepositoryImpl(ref.read(homeRepositoryProvider)),
);

final addExpenseUseCaseProvider = Provider<AddExpenseUseCase>(
  (ref) => AddExpenseUseCase(ref.read(expenseRepositoryProvider)),
);

// ─── State ───────────────────────────────────────────────────────

/// State for the add expense form.
class AddExpenseState {
  final String amount;
  final CurrencyType currency;
  final TransactionType transactionType;
  final String? selectedCategoryId;
  final String? selectedCategoryName;
  final IconData? selectedCategoryIcon;
  final Color? selectedCategoryColor;
  final String note;
  final bool isLoading;
  final String? error;

  /// Real-time converted amounts from API.
  final Map<String, double> convertedAmounts;
  final bool isLoadingRates;

  const AddExpenseState({
    this.amount = '0',
    this.currency = CurrencyType.vnd,
    this.transactionType = TransactionType.expense,
    this.selectedCategoryId,
    this.selectedCategoryName,
    this.selectedCategoryIcon,
    this.selectedCategoryColor,
    this.isLoading = false,
    this.error,
    this.note = '',
    this.convertedAmounts = const {},
    this.isLoadingRates = false,
  });

  AddExpenseState copyWith({
    String? amount,
    CurrencyType? currency,
    TransactionType? transactionType,
    String? selectedCategoryId,
    String? selectedCategoryName,
    IconData? selectedCategoryIcon,
    Color? selectedCategoryColor,
    String? note,
    bool? isLoading,
    String? error,
    Map<String, double>? convertedAmounts,
    bool? isLoadingRates,
  }) {
    return AddExpenseState(
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      transactionType: transactionType ?? this.transactionType,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      selectedCategoryName: selectedCategoryName ?? this.selectedCategoryName,
      selectedCategoryIcon: selectedCategoryIcon ?? this.selectedCategoryIcon,
      selectedCategoryColor: selectedCategoryColor ?? this.selectedCategoryColor,
      note: note ?? this.note,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      convertedAmounts: convertedAmounts ?? this.convertedAmounts,
      isLoadingRates: isLoadingRates ?? this.isLoadingRates,
    );
  }

  double get amountValue => double.tryParse(amount) ?? 0;

  /// Convert to USD for display (fallback).
  double get convertedUSD => amountValue / CurrencyType.usdToVndRate;

  bool get isIncome => transactionType == TransactionType.income;
}

// ─── State Notifier ──────────────────────────────────────────────

class AddExpenseNotifier extends StateNotifier<AddExpenseState> {
  final AddExpenseUseCase _addExpenseUseCase;
  final Ref _ref;

  AddExpenseNotifier(this._addExpenseUseCase, this._ref)
      : super(const AddExpenseState()) {
    _loadExchangeRates();
  }

  ExchangeRateData? _ratesData;

  /// Load exchange rates on init.
  Future<void> _loadExchangeRates() async {
    state = state.copyWith(isLoadingRates: true);
    try {
      final service = _ref.read(exchangeRateServiceProvider);
      _ratesData = await service.getLatestRates();
      _updateConvertedAmounts();
      state = state.copyWith(isLoadingRates: false);
    } catch (_) {
      state = state.copyWith(isLoadingRates: false);
    }
  }

  /// Update converted amounts for popular currencies.
  void _updateConvertedAmounts() {
    if (_ratesData == null) return;

    final amount = state.amountValue;
    if (amount <= 0) {
      state = state.copyWith(convertedAmounts: {});
      return;
    }

    final currencies = ['USD', 'EUR', 'GBP', 'JPY', 'KRW', 'CNY', 'THB', 'SGD'];
    final converted = <String, double>{};

    for (final code in currencies) {
      final rate = _ratesData!.getRate(code);
      if (rate != null) {
        converted[code] = amount * rate; // VND → foreign
      }
    }

    state = state.copyWith(convertedAmounts: converted);
  }

  /// Toggle between income and expense.
  void setTransactionType(TransactionType type) {
    state = state.copyWith(transactionType: type);
  }

  /// Append digit to amount.
  void appendDigit(String digit) {
    if (state.amount == '0') {
      state = state.copyWith(amount: digit);
    } else {
      state = state.copyWith(amount: state.amount + digit);
    }
    _updateConvertedAmounts();
  }

  /// Remove last digit.
  void deleteLast() {
    if (state.amount.length <= 1) {
      state = state.copyWith(amount: '0');
    } else {
      state = state.copyWith(
        amount: state.amount.substring(0, state.amount.length - 1),
      );
    }
    _updateConvertedAmounts();
  }

  /// Clear amount.
  void clearAmount() {
    state = state.copyWith(amount: '0');
    _updateConvertedAmounts();
  }

  /// Toggle currency between VND and USD.
  void toggleCurrency() {
    state = state.copyWith(
      currency: state.currency == CurrencyType.vnd
          ? CurrencyType.usd
          : CurrencyType.vnd,
    );
  }

  /// Select a category.
  void selectCategory({
    required String id,
    required String name,
    required IconData icon,
    required Color color,
  }) {
    state = state.copyWith(
      selectedCategoryId: id,
      selectedCategoryName: name,
      selectedCategoryIcon: icon,
      selectedCategoryColor: color,
    );
  }

  /// Update note.
  void updateNote(String note) {
    state = state.copyWith(note: note);
  }

  /// Save the transaction (income or expense) to Firestore.
  Future<bool> saveExpense() async {
    if (state.amountValue <= 0) {
      state = state.copyWith(error: 'Vui lòng nhập số tiền');
      return false;
    }
    if (state.selectedCategoryId == null) {
      state = state.copyWith(error: 'Vui lòng chọn hạng mục');
      return false;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final defaultTitle = state.isIncome
          ? (state.selectedCategoryName ?? 'Thu nhập')
          : (state.selectedCategoryName ?? 'Chi tiêu');

      final transaction = TransactionEntity(
        id: 't${DateTime.now().millisecondsSinceEpoch}',
        title: defaultTitle,
        amount: state.amountValue,
        type: state.transactionType,
        categoryId: state.selectedCategoryId!,
        categoryName: state.selectedCategoryName ?? '',
        categoryIcon: state.selectedCategoryIcon ?? Icons.category,
        categoryColor: state.selectedCategoryColor ?? AppColors.categoryOther,
        createdAt: DateTime.now(),
        note: state.note.isEmpty ? null : state.note,
      );

      await _addExpenseUseCase(transaction);

      // Refresh dashboard data from Firestore
      _ref.invalidate(dashboardProvider);

      state = const AddExpenseState(); // Reset form
      _loadExchangeRates(); // Reload rates for next entry
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final addExpenseProvider =
    StateNotifierProvider.autoDispose<AddExpenseNotifier, AddExpenseState>(
  (ref) => AddExpenseNotifier(
    ref.read(addExpenseUseCaseProvider),
    ref,
  ),
);
